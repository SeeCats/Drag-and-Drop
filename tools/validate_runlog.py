#!/usr/bin/env python3
"""
validate_runlog.py - integrity checker for user://run_log.jsonl.

Reconstructs every round through the resolver (mirrors CurrentRoll.compute_outcome,
ledger form per ADR-002) and cross-checks the logged numbers. Catches: resolver drift
between game and tools, HP-chain breaks, swap reveals that don't match the dice, and
rotate actions that don't match the shift they claim.

HOW TO RUN
  python3 tools/validate_runlog.py [path-to-run_log.jsonl]
  Default path: %APPDATA%/Godot/app_userdata/Drag_Drop/run_log.jsonl (Windows).

CHECKS PER ROUND
  - deal/take == resolver output from `after` dice + `monster_roll` (exact when the
    victim survived; clamped-not-exceeding when someone died — HP floors at 0).
  - kill-skip: monster died -> take == 0.
  - swap: `after[to]` value == the logged `rerolled` reveal.
  - rotate: `after` == `start` cycled by the claimed shift. Both schemas accepted:
    {"from","to"} (2026-07-06 input rework) and legacy {"dir"}.
  - HP chain: round hp_before == previous round hp_after; fight hp_in == first
    hp_before; hp_out == last player hp_after; cleared/died final_hp consistent.

SKIPPED ROUNDS
  The final round of an abandoned run is skipped when it still carries its
  begin_round defaults (deal 0, take 0, hp unchanged): the player quit before the
  round resolved, so there is nothing to verify. Skips are counted and reported.

Exit code 0 = all clean (CI-friendly); 1 = any violation.
"""

import json
import os
import sys

E = {"RED": 0, "GREEN": 1, "BLUE": 2, "WHITE": 3}
PMIN = [1, 1, 0, 0]
MMIN = [1, 1, 0, 0]


def resolve(pr, mr, m_extra=(), pmin=None, mods=None):
    """Mirror of CurrentRoll.compute_outcome: base armor/evasion, anti both ways, Puncture/Vuln, shield, payback."""
    mods = mods or {}
    p, m = pr[:], mr[:]
    floor = pmin or PMIN
    base_before_armor = p[0]
    p[0] = max(p[0] - mods.get("armor", 0), min(floor[0], p[0]))
    p[1] = max(p[1] - mods.get("evasion", 0), min(floor[1], p[1]))
    cut = p[2] * (2 if p[3] in mods.get("exposure", []) else 1)
    m[p[3]] = max(m[p[3]] - cut, MMIN[p[3]])
    p[m[3]] = max(p[m[3]] - m[2], min(floor[m[3]], p[m[3]]))
    player, doubled = [], 0
    for i in range(p[1]):
        amount = p[0] + mods.get("puncture", 0) * (2 if i < mods.get("puncture_echo", 0) else 1)
        if i < mods.get("vuln_charges", 0):
            if mods.get("vuln_before_armor"):
                amount += base_before_armor + mods.get("puncture", 0) * (2 if i < mods.get("puncture_echo", 0) else 1)   # 2a - b (2026-12-20)
            else:
                amount *= 2   # older rounds: doubled after armor
            doubled += 1
        player.append(amount)
    shield = mods.get("shield", 0) + doubled * mods.get("bulwark", 0)
    absorbed, take = 0, 0
    for amount in [m[0]] * m[1] + list(m_extra):
        got = min(amount, shield)
        shield -= got
        absorbed += got
        take += amount - got
    deal = sum(player)
    if mods.get("discharge_mult", 0) and shield > 0:
        deal += shield * mods["discharge_mult"]
    if mods.get("reflect_percent", 0) and absorbed > 0:
        deal += absorbed * mods["reflect_percent"] // 100
    return deal, take


def rotate_shift(action):
    """Slots the values moved right, from either rotate schema."""
    if "to" in action:
        return (action["to"] - action["from"]) % 3
    return 1 if action.get("dir", 1) >= 0 else 2


# Before this fix a commit-time KO revived the boss before the player's attack, and its counter still hit.
COMMIT_REVIVE_FIX_TS = "2026-12-21T17:25:00"


def check_round(rd, problems, where, ts=""):
    vals = [d[0] for d in rd["after"]]
    els = [E[d[1]] for d in rd["after"]]
    # PROJECT_ROLL effects can modify the published roll beyond what the dice imply
    # (e.g. resonance's mult boost) — the seam logs the final roll; prefer it.
    pr = next((e["roll"] for e in rd.get("events", [])
               if e.get("trigger") in ("PROJECT_ROLL", "PROJECT_PATTERN") and "roll" in e), None)
    if pr is None:
        pr = [vals[0], vals[1], vals[2], els[2]]
    raw_deal, raw_take = resolve(pr, rd["monster_roll"], rd.get("monster_extra", []), rd.get("player_min"), rd.get("ledger_mods"))
    m_died = rd["hp_after"]["monster"] == 0
    p_died = rd["hp_after"]["player"] == 0
    # Mid-round HP gains offset the apparent take: era-2 sparse "healed" key, or era-3
    # dispatcher events (COMMIT deltas land between hp_before and hp_after). Commit-time
    # monster damage (blasts) likewise inflates the apparent deal beyond the resolver's.
    healed = rd.get("healed", 0)
    deal_bonus = 0
    commit_php = 0
    for ev in rd.get("events", []):
        if ev.get("trigger") == "COMMIT":
            commit_php += ev.get("delta_player_hp", 0)
            deal_bonus += -ev.get("delta_monster_hp", 0)
        elif ev.get("trigger") == "TOKEN_DEATH" and not ev.get("between_rounds"):
            deal_bonus += -ev.get("delta_monster_hp", 0)   # commit-time overwrite payouts (Ignite backlash)
    healed += commit_php
    raw_deal += deal_bonus

    # Revive round: a monster life was spent mid-round — HP refilled to max before
    # record_result ran, so the logged deal is meaningless (kill depth + refill hidden).
    # Current rule: the KO skips the counter like any kill (take 0). Earliest revive
    # rounds predate the skip (the boss still attacked) — accept that era's take too.
    if rd.get("revive"):
        expected_take = max(raw_take - healed, 0)
        allowed = [max(-healed, 0), expected_take]
        if ts and ts < COMMIT_REVIVE_FIX_TS:
            allowed.append(min(expected_take, rd["hp_before"]["player"]))   # that era's counter, clamped at the player's death
        if rd["take"] not in allowed:
            problems.append(f"{where}: revive-round take {rd['take']} matches neither kill-skip nor pre-skip era")
    # Commit-kill: a commit-time detonation dropped the player to 0 before the attack
    # phases ran (the FSM catches the death at the next boundary). No attack exchange
    # happened, so deal is commit blasts only and take is the detonation clamped to HP.
    elif p_died and commit_php < 0 and rd["hp_before"]["player"] + commit_php <= 0:
        if rd["deal"] != deal_bonus:
            problems.append(f"{where}: commit-kill deal {rd['deal']} != commit blasts {deal_bonus}")
        if rd["take"] != rd["hp_before"]["player"]:
            problems.append(f"{where}: commit-kill take {rd['take']} != hp_before {rd['hp_before']['player']}")
    elif m_died:
        if raw_deal < rd["deal"]:
            problems.append(f"{where}: kill deal {rd['deal']} exceeds resolver {raw_deal}")
        if rd["take"] != max(-healed, 0):
            problems.append(f"{where}: monster died but take={rd['take']} (kill must skip counter)")
    else:
        expected_take = max(raw_take - healed, 0)
        if raw_deal != rd["deal"]:
            problems.append(f"{where}: deal {rd['deal']} != resolver {raw_deal}")
        if p_died:
            if expected_take < rd["take"]:
                problems.append(f"{where}: death take {rd['take']} exceeds resolver {expected_take}")
        elif expected_take != rd["take"]:
            problems.append(f"{where}: take {rd['take']} != resolver {raw_take} - healed {healed}")

    # Lucky's commit upgrades land AFTER the action: `after` is post-upgrade, while
    # `start` and the swap's `rerolled` are pre-upgrade — fold them into expectations.
    upgrades = {u["slot"]: u["value"] for ev in rd.get("events", [])
                if ev.get("trigger") == "COMMIT" for u in ev.get("face_upgrades", [])}
    action = rd["action"]
    if action["type"] == "swap":
        expected_reveal = upgrades.get(action["to"], action.get("rerolled"))
        if rd["after"][action["to"]][0] != expected_reveal:
            problems.append(f"{where}: swap reveal {expected_reveal} != after[{action['to']}]")
    if action["type"] == "rotate":
        sh = rotate_shift(action)
        expected = [list(rd["start"][(i - sh) % 3]) for i in range(3)]
        for slot, value in upgrades.items():
            expected[slot][0] = value
        if [list(d) for d in rd["after"]] != expected:
            problems.append(f"{where}: rotate {action} doesn't match start->after shift")


def unresolved(rd):
    """True when a round still carries its begin_round defaults — committed-or-not, it never resolved."""
    return rd["deal"] == 0 and rd["take"] == 0 and rd["hp_after"] == rd["hp_before"]


def check_run(idx, run, problems):
    php = run["start_hp"]
    skipped = 0
    for fi, f in enumerate(run["fights"]):
        where_f = f"run{idx} {f['monster']}"
        if f["rounds"] and f["rounds"][0]["hp_before"]["player"] != f["hp_in"]:
            problems.append(f"{where_f}: hp_in {f['hp_in']} != first hp_before")
        # Between-fight heals (campfire, future boss full-heal) legally RAISE carried HP;
        # only a silent drop between fights is a violation.
        if f["hp_in"] < php:
            problems.append(f"{where_f}: hp_in {f['hp_in']} below carried hp {php}")
        prev = None
        for j, rd in enumerate(f["rounds"]):
            where = f"{where_f} rd{j}"
            # Era gap: revive rounds logged before the counter-skip fix never closed (hp_after
            # stuck at begin_round defaults) — the chain restarts after them, nothing to verify.
            prev_rd = f["rounds"][j - 1] if j > 0 else None
            if prev_rd is not None and prev_rd.get("revive") and prev_rd["hp_after"] == prev_rd["hp_before"]:
                prev = None
            if prev is not None:
                # Era-3 ROLL events (round-start reroll procs) land BETWEEN the previous
                # round's hp_after and this round's hp_before — fold their deltas in.
                exp_m = prev["monster"] + sum(e.get("delta_monster_hp", 0)
                                              for e in rd.get("events", []) if e.get("trigger") == "ROLL"
                                              or (e.get("trigger") == "TOKEN_DEATH" and e.get("between_rounds")))
                exp_p = prev["player"] + sum(e.get("delta_player_hp", 0)
                                             for e in rd.get("events", []) if e.get("trigger") == "ROLL")
                if rd["hp_before"] != {"player": exp_p, "monster": exp_m}:
                    problems.append(f"{where}: hp_before != previous hp_after (+ round-start event deltas)")
            # An abandoned run's final round may be a quit-before-resolve: defaults only, nothing to verify.
            tail = (run["outcome"] == "abandoned" and fi == len(run["fights"]) - 1
                    and j == len(f["rounds"]) - 1)
            if tail and unresolved(rd):
                skipped += 1
            else:
                check_round(rd, problems, where, run.get("ts", ""))
            prev = rd["hp_after"]
        if f["rounds"]:
            last = f["rounds"][-1]["hp_after"]["player"]
            if f["hp_out"] is not None and f["hp_out"] != last:
                problems.append(f"{where_f}: hp_out {f['hp_out']} != last hp_after {last}")
            php = last
    if run["outcome"] == "died" and run["final_hp"] != 0:
        problems.append(f"run{idx}: died but final_hp={run['final_hp']}")
    return skipped


def default_path():
    appdata = os.environ.get("APPDATA", "")
    return os.path.join(appdata, "Godot", "app_userdata", "K CUP HUNTERS", "run_log.jsonl")


def main():
    path = sys.argv[1] if len(sys.argv) > 1 else default_path()
    if not os.path.exists(path):
        print(f"no run_log at {path}")
        return 1
    runs = [json.loads(line) for line in open(path, encoding="utf-8")]
    problems = []
    skipped = 0
    for idx, run in enumerate(runs):
        skipped += check_run(idx, run, problems)
        rounds = sum(len(f["rounds"]) for f in run["fights"])
        print(f"run{idx:3d} {run['ts']}  {run['outcome']:9s} died_to={str(run['died_to']):9s} "
              f"final_hp={run['final_hp']:3d} rounds={rounds}")
    total = sum(sum(len(f["rounds"]) for f in r["fights"]) for r in runs)
    print(f"\n{len(runs)} runs, {total} rounds checked, {skipped} unresolved abandoned tails skipped")
    if problems:
        print(f"PROBLEMS ({len(problems)}):")
        for p in problems:
            print(" -", p)
        return 1
    print("ALL CLEAN")
    return 0


if __name__ == "__main__":
    sys.exit(main())

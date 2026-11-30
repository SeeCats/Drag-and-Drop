# quick_sim_mods v5 | 2026-08-18 | mod-structure check: which boon builds move the clear rate?
#   v2 adds lucky_low: the lucky token targets the LOWEST rolled die (post roll) instead of a random one.
#   v3 FIXES the resolver floors: game's compute_outcome floors base/mult at 1 after anti (PMIN/MMIN
#   [1,1,0,0]) — v1/v2 (and quick_sim_lucky v1) floored at 0, so armor walls read as unbreakable.
#   v4 adds lucky_slot: the token sits on the BASE SLOT (suffix furniture) — whichever die is routed there
#   rerolls at commit (2 chances, keep highest). The routed policy scores rotations by the EXACT EXPECTED
#   post-reroll value (the player commits before seeing the reroll) and resolves by sample, so "feed the
#   lowest die into the lucky slot" is a strategy the router can discover, not a scripted rule.
#   v5 adds the MAX family (max-tree-draft: the position READS ITS POOL MAX while the token lives — a
#   certainty, no gamble; die-relative max 4/6/4). Duration 1 for arm parity (Lasting Max unsimmed).
#   max_rand = random die maxed; max_high = the HIGHEST-rolled die maxed (owner-requested anti-target);
#   max_slot = BASE slot maxed — the routed die reads its own pool max, scored exactly (certainty).
# Pass-only policy (no swaps/rotates) — isolates the mods' contribution.
# Voyage reality: gauntlet Alligator -> Ghost -> Slime (2 lives: KO refills, pattern resets, KO turn skips counter).
# Base kit (all arms): mark/lucky/ignite interpreters + mark_applier_t0 (marks = 1 pip) + blue innate lucky x1.
# Builds = base kit + one family's placer at a tier (+ that family's pooled appliers at t1 where noted).
# Mechanics mirrored from code ground truth:
#   mark_placer_base tN: chance N*25% each round, mark the BASE slot die, duration 1 -> +1 base this commit.
#   ignite_placer tN: chance N*25% each round, ignite a RANDOM monster chip (overwrites that cell);
#     with ignite appliers t1: pips 2, duration 3; burn = sum(max(pips,1)) per commit while tokens live.
#   lucky_random_dice tN: chance N*25% each round, lucky a random die; lucky_applier_pips t1 -> 2 reroll
#     chances at commit, keep highest, token consumed.
import itertools
import random

RED, GREEN, BLUE = 0, 1, 2
# GDD §4 identities (2026-09-30 sync): all dice = Base [1,2,3,4] + innate transform;
# GREEN = x2-the-highest -> [1,2,3,8] (the spike die; replaces the old d6)
POOLS = {RED: [2, 3, 4], GREEN: [1, 2, 3, 8], BLUE: [1, 2, 3, 4]}
ARMOR, EVADE, STRIP = 0, 1, 2
# (name, hp, lives, patterns) — patterns as in quick_sim_lucky v1 for comparability
GAUNTLET = [
    ("Alligator", 24, 1, [[1, 3, 2, 0], [3, 1, 2, 0]]),
    ("Ghost",     20, 1, [[2, 5, 1, 0], [2, 2, 4, 1], [5, 2, 1, 0]]),
    ("Slime",     25, 2, [[4, 3, 3, 0], [1, 1, 4, 0], [3, 5, 3, 1]]),
]


def exp_best(v, pool, chances=2):
    """Exact E[max(current, <chances> draws)] over the die's pool."""
    total = 0
    combos = 0
    for draws in itertools.product(pool, repeat=chances):
        total += max(v, *draws)
        combos += 1
    return total / combos


def roll_die(elem):
    v = random.choice(POOLS[elem])
    if elem == BLUE:  # innate lucky x1
        v = max(v, random.choice(POOLS[elem]))
    return v


def resolve(p, m):
    pb, pm, pa, pat = p
    mb, mm, ma, mat = m
    pa2, ma2 = pa, ma
    if pat == STRIP: ma2 = max(ma - pa, 0)
    if mat == STRIP: pa2 = max(pa - ma, 0)
    php, phits = pb, pm
    mdmg, mhits = mb, mm
    if mat == ARMOR: php = max(pb - ma2, 1)
    if mat == EVADE: phits = max(pm - ma2, 1)
    if pat == ARMOR: mdmg = max(mb - pa2, 1)
    if pat == EVADE: mhits = max(mm - pa2, 1)
    return php * phits, mdmg * mhits


def run(build, tier, routed=False):
    chance = tier * 0.25
    hp = 20
    fights = 0
    for name, mhp_max, lives, patterns in GAUNTLET:
        mhp, left = mhp_max, lives
        rnd = 0                      # pattern cursor (resets on revive)
        tokens = {}                  # ignite: chip index -> [pips, duration]
        while True:
            dice = [roll_die(RED), roll_die(GREEN), roll_die(BLUE)]
            elems = [RED, GREEN, BLUE]
            base_bonus = 0
            if build == "mark" and random.random() < chance:
                base_bonus = 1       # 1-pip mark on the base slot, lives this commit
            if build == "lucky" and random.random() < chance:
                i = random.randrange(3)
                for _ in range(2):   # applier t1 = 2 chances, keep highest
                    dice[i] = max(dice[i], random.choice(POOLS[elems[i]]))
            if build == "lucky_low" and random.random() < chance:
                low = min(dice)
                i = random.choice([j for j in range(3) if dice[j] == low])
                for _ in range(2):   # applier t1 = 2 chances, keep highest
                    dice[i] = max(dice[i], random.choice(POOLS[elems[i]]))
            if build == "max_rand" and random.random() < chance:
                i = random.randrange(3)
                dice[i] = POOLS[elems[i]][-1]   # the die reads its pool max this round
            if build == "max_high" and random.random() < chance:
                high = max(dice)
                i = random.choice([j for j in range(3) if dice[j] == high])
                dice[i] = POOLS[elems[i]][-1]
            burn = 0
            if build == "ignite":
                if random.random() < chance:
                    tokens[random.randrange(3)] = [2, 3]   # pips 2, duration 3 (appliers t1)
                burn = sum(max(t[0], 1) for t in tokens.values())
                for i in list(tokens):
                    tokens[i][1] -= 1
                    if tokens[i][1] <= 0:
                        del tokens[i]
            mp = patterns[rnd % len(patterns)]
            slot_lucky = build == "lucky_slot" and random.random() < chance
            slot_max = build == "max_slot" and random.random() < chance
            if routed:
                # one-move budget: try the 3 cyclic rotations, keep the best (kill > max deal-take).
                # A lucky BASE slot is scored at the exact expected post-reroll value (reroll unseen at
                # commit); a maxed BASE slot is a certainty — scored and resolved at the die's pool max.
                best = None
                for r in range(3):
                    d = dice[-r:] + dice[:-r]
                    e = elems[-r:] + elems[:-r]
                    b = exp_best(d[0], POOLS[e[0]]) if slot_lucky else d[0]
                    if slot_max:
                        b = POOLS[e[0]][-1]
                    cand = [b + base_bonus, d[1], d[2], [ARMOR, EVADE, STRIP][e[2]]]
                    dl, tk = resolve(cand, mp)
                    score = (dl + burn >= mhp, dl - tk)
                    if best is None or score > best[0]:
                        best = (score, r)
                r = best[1]
                d = dice[-r:] + dice[:-r]
                e = elems[-r:] + elems[:-r]
                if slot_lucky:
                    for _ in range(2):   # the routed die rerolls in the lucky slot, keep highest
                        d[0] = max(d[0], random.choice(POOLS[e[0]]))
                if slot_max:
                    d[0] = POOLS[e[0]][-1]
                p = [d[0] + base_bonus, d[1], d[2], [ARMOR, EVADE, STRIP][e[2]]]
                deal, take = resolve(p, mp)
            else:
                p = [dice[0] + base_bonus, dice[1], dice[2], [ARMOR, EVADE, STRIP][elems[2]]]
                deal, take = resolve(p, mp)
            mhp -= deal + burn
            if mhp <= 0:
                left -= 1
                if left <= 0:
                    break
                mhp, rnd, tokens = mhp_max, 0, {}   # revive: refill, pattern one, no counter this turn
                continue
            hp -= take
            if hp <= 0:
                return fights, 0, False
            rnd += 1
        fights += 1
    return fights, hp, True


def arm(label, build, tier, n=20000, seed=7, routed=False):
    random.seed(seed)
    clears = tot_fights = tot_hp = 0
    for _ in range(n):
        f, hp, ok = run(build, tier, routed)
        clears += ok
        tot_fights += f
        tot_hp += hp if ok else 0
    print(f"{label:>12}: clear {clears/n:6.1%} | avg fights cleared {tot_fights/n:.2f} | avg final HP (clears) {tot_hp/max(clears,1):.1f}")


print("# quick_sim_mods v5 | 2026-08-18 | N=20000/arm seed=7 | pass-only | gauntlet Alligator/Ghost/Slime(x2 lives) | resolver floors fixed to game truth")
arm("vanilla", None, 0)
for t in (1, 2, 3, 4):
    arm(f"mark t{t}", "mark", t)
for t in (2, 4):
    arm(f"ignite t{t}", "ignite", t)
for t in (2, 4):
    arm(f"lucky t{t}", "lucky", t)
for t in (2, 4):
    arm(f"lucky_low t{t}", "lucky_low", t)
print("# routed policy: best of the 3 cyclic rotations each turn (the game's one-move budget)")
arm("vanilla RT", None, 0, routed=True)
arm("mark t4 RT", "mark", 4, routed=True)
arm("ignite t4 RT", "ignite", 4, routed=True)
print("# lucky showcase (routed): random target vs lowest-die target vs lucky BASE SLOT, across tiers")
for t in (1, 2, 3, 4):
    arm(f"lucky t{t} RT", "lucky", t, routed=True)
for t in (1, 2, 3, 4):
    arm(f"lcklow t{t} RT", "lucky_low", t, routed=True)
for t in (1, 2, 3, 4):
    arm(f"lckslt t{t} RT", "lucky_slot", t, routed=True)
print("# max showcase (routed): random die vs highest-rolled die vs maxed BASE SLOT, across tiers")
for t in (1, 2, 3, 4):
    arm(f"maxrnd t{t} RT", "max_rand", t, routed=True)
for t in (1, 2, 3, 4):
    arm(f"maxhi  t{t} RT", "max_high", t, routed=True)
for t in (1, 2, 3, 4):
    arm(f"maxslt t{t} RT", "max_slot", t, routed=True)

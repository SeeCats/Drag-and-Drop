# Code session handoff (2026-12-16)

You are the **Code Claude** session for K CUP DAEMON HUNTER (Godot 4.6), repo root `Documents/drag-drop/DragAndDrop`. Pick up cold from the docs, not from memory.

## Read first, in this order
1. `CLAUDE.md`: rules, architecture, gotchas. Especially "Full mod pool (2026-12-10)", "Commit-time writes", "Mods button", and the gotchas on GDScript name clashes and the stale bash mount.
2. `HISTORY.md`: the top entries, 2026-12-09 to 12-10 (newest on top).
3. `docs/code-gap-2026-12-09.md`: what's built and what isn't. Its status note says most rows were built 12-10 in one untested pass.
4. `docs/launch-roster-2026-12-08.md`: owner rulings, sections 12-08 / 12-09 / 12-10.
5. `docs/monster-list-2026-12-09.md`: the monster roster.

## Owner's working rules (also in CLAUDE.md)
- Explain the plan before changing code and get permission; give the reasoning step by step, briefly.
- Be brief and brutally honest; push back with evidence.
- **Never name work items by code** ("F8", "M4", "0.3"). Use descriptive, function-like titles ("token generator system").
- **Never run git.** The owner commits in GitHub Desktop.
- Update CLAUDE.md, HISTORY.md (one line per doc edit, entry headed with the author), and the gap list in the same session as the code.
- Flag out-of-lane edits (the GDD and the launch roster are Design's) in HISTORY and in chat.
- Validator: `python3 tools/validate_runlog.py "<user data>/K CUP HUNTERS/run_log.jsonl"`. Keep it clean after every change.

## Where things stand
- **Built and played:** Pattern as a complete type; monster token placements (Scorching Sun: Toxic; Ghost elite: Ethereal; Poly Switch / Cheap Replica: growth); live monster dice + projection; floor easy/hard pools; elites pay double; commit-time token writes; tier cap 3 with held+1 offers; tokens never expire by default; Lucky never used up; floor-at-own-minimum; Mods button (Tab) + F1 debug panel, both logged to `mods_views`.
- **Built 12-10, only partly exercised in play:** the full mod pool:
  - token death events, die-valued tokens;
  - resolver damage modifiers (shield, Vuln, Puncture, exposure, discharge/reflect, monster base armor/evasion vs pierce/accuracy);
  - all token interpreters, ~45 suffixes (`suffix_effect.gd`), generators (`generator_effect.gd`, 24 equally weighted trigger options, t1/t2), dice mods, stat mods;
  - the code-built offer catalog (`boon_catalog.gd`).
- **Proven in play (12-10 run, cleared):** Vuln and Volatility generators; Vuln in the resolver; commit-time overwrite stopping Cheap Replica's growth.
- **Never run in play yet:** every suffix, Shield, Puncture, Mark / Anti mark rolls, token-death reactions, dice mods, stat mods.

## Not built (by owner decision)
Riposte · "every 5/4/3 rerolls" trigger · generator t3 · Anti mark breach (monsters have no shield) · Random-pair face display · Stability on the commit swap reroll. Sims (`balance_sim`, `quick_sim_mods`) are stale.

## Open threads
- **For Design:** getting the suffix for a held generator is too hard (~3% per offer); the owner has a fix. Also: a "penetrating → Volatility" generator always waits a commit before it can pop.
- **Parked:** dev cheat mode (pick the monster, grant any mod or tier, place any token; editor only). The owner wants it before deep interaction testing.
- **Maybe:** a colour version of the "highest roll at round start" trigger (owner said maybe).
- **Balance:** campfire weighting; Scorching Sun / Upgraded Alien / boss HP numbers; Ghost elite tuning after the mods settle.
- **Known shortcuts to revisit:** Shield discharge/reflect are paid as extra player hits in the same round; the shield preview ignores a pending swap's face; Puncture temper counts landed hits only.

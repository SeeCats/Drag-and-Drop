# Monster book — epoch-2 bestiary

**Author:** Design Claude + owner, started 2026-08-06. **Status:** design entries for epoch-2 monsters and bosses (the lengthy/costly fight regime, §6.3 boss anatomy). All numbers are first-pass placeholders per the balance-later convention — cycles and mechanics are the design; the sim prices them (rooms↔rounds falls out of the first boss ramp, §8.6.1). Pattern notation: `[base, mult, anti, anti_type]`, anti_type indices per `Rollables.Element` (0=RED, 1=GREEN, 2=BLUE, 3=WHITE).

---

## Slime 2 (first epoch-2 boss — owner's design, 2026-08-06)

**Role:** the token game's teacher. First boss of the run; forcibly demonstrates the §6.3 ramp (self-applied buff tokens) and that telegraphed lethality is answerable through the ordinary anti game.

**Cycle:**

| Beat | Pattern | Notes |
|---|---|---|
| Opener | `4510` | 20-damage-potential opener — teaches respect round one |
| Seed | `2241` | begins self-marking (below) |
| Loop | `2410` → `4211` → `2210` | repeats; one self-mark lands each turn |
| Slam | `5500` | fires when 3 marks are up; consumes all marks; cycle resets |

**The doom clock.** Each turn of its cycle the boss **marks one of its own chips** with a `×∞` buff token (its BASE/MULT/ANTI chips = its three token positions, §6.3). At **3 marks** it slams `5500` (25 raw). **The slam consumes all three marks** (death cause: `consumed`) and the counter resets — the fight is pressure *waves*, not a one-way doom: window closes, slam, window reopens with the player wounded.

**Telegraph (announced-killer law, §6.3):** at 2 marks the lookahead shows the incoming `5500` — the third mark and the slam are information the player had. No hidden spikes; §3.4 holds.

**The outs (owner ruling — "two ways to deal with it," §7.6-legal for every build):**
1. **Race it.** ~5 rounds from opener to slam is a generous kill window for an on-curve build.
2. **Defend it.** The slam is an **anti puzzle on an announced round**: evade shaves the mult, a well-arranged answer reduces 25 to roughly **5 + marks** — survivable, then the wave resets. The baseline counterplay is the core dice game played well, not a build requirement.
3. *(Purchased third way)* **Dispel it.** Enemy-board token reach (catalog #3, sold never ambient — scope law) overwrites its marks and holds the counter below 3 indefinitely. Luxury, not requirement.

**Archetype notes:** dispel-invested builds trivialize the clock (intended — they paid for it); sacrifice builds get consumption/overwrite death events off the enemy board to farm; everyone else plays the race-or-defend rhythm.

**Rulings this entry produced (canon):**
- **`×∞` tokens are legal** — infinite duration never ticks; such a token dies only by overwrite or consumption (§8.5 token law amendment).
- Slam-consumes-marks; counter resets per wave.
- The lookahead (#11) is required boss UI (already §6.3).

**Multi-life (rulings owner-confirmed 2026-08-06):** bosses carry multiple lives (§6.3) — on a break the monster **does nothing that turn**, **its board is wiped (boss- and player-placed tokens alike — the player's own board never wipes)**, and **no damage overflows** into the next life; then it resets into the next phase. The break is the fight's climactic beat. Slime 2 first-pass: **2 lives** (⚑ count still owner's), second phase seeding faster (the same lesson, urgent). Breaking a life as the slam is announced = the fourth out.

**Sim requests (Code, rule 4):** rounds-to-kill distribution vs on-curve epoch-2 builds (does the 5-round window hold?); slam survival rates by anti investment; the ramp slope → rooms↔rounds read (§8.6.1).

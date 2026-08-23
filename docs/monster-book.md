# Monster book — epoch-2 bestiary

**Author:** Design Claude + owner, started 2026-08-06. **Status:** design entries for epoch-2 monsters and bosses (the lengthy/costly fight regime, §6.3 boss anatomy). All numbers are first-pass placeholders per the balance-later convention — cycles and mechanics are the design; the sim prices them (rooms↔rounds falls out of the first boss ramp, §8.6.1). Pattern notation: `[base, mult, anti, anti_type]`, anti_type indices per `Rollables.Element` (0=RED, 1=GREEN, 2=BLUE, 3=WHITE).

---

## The authoring heuristic — the outcome triplet (owner + Design, 2026-08-19; from the first demo sims + play)

**Every turn resolves into ~three branches, and a monster's HP-loss distribution is the path-sum of those branches over the fight** (owner's frame). A monster is authored as four numbers, each owning exactly one property of that distribution:

1. **`(low, high)` — the branch VALUES.** Take-after-defense ≈ `high` (cheap branch: floor the low factor), `low` (premium branch: floor the high factor), or `0` (race branch: kill first).
2. **Dice pools set the branch ODDS** (owner's formula, floor-corrected: flooring factor F needs anti ≥ F−1, so odds = `(M−F+2)/M`, capped at 1). Which girl answers is decided by the threat shape — armor (RED) cuts base only, evasion (GREEN) cuts mult only:

| Monster | Cheap branch | Premium branch |
|---|---|---|
| Flurry `[2,5]` | RED any → take 5 (**100%**) | GREEN ≥4 → take 2 (**1/2**) |
| Heavy `[5,2]` | GREEN any → take 5 (**100%**) | RED ≥4 → take 2 (**1/3**) |
| Heavy `[6,2]` | GREEN any → take 6 | RED needs 5 → **impossible** |

Identity asymmetry falls out: flurries can be fully answered (Sunny's d6 reaches); big heavies can never be fully armored (Maggie caps at 4) — a base-6 heavy is race-or-eat *by construction*. "Armor is steady but bounded" as math, not flavor.
3. **Monster HP sets the race branch** — HP ≤ max one-shot means the race exists (owner's rule: small-monster HP = max one-shot damage; §7.10's band is "how often the race branch is live").
4. **Monster anti sets the SAMPLE COUNT** — it never touches the take-branches; it adds turns, i.e. more draws from the same distribution. Stalling = sampling. Spike rounds author the tail separately.

**The ceiling caveat (keeps the heuristic honest):** the branch odds assume the right-color die is *spare* — the §3.5 knot taxes every defensive seat, so measured branch-take rates sit below the dice math. **The heuristic-vs-sim gap is the knot's bite, quantified, per monster**: gap ≈ 0 → the defense was free (no tension); gap huge → the defense is unaffordable (frustration). Watch it as a stat.

**Distribution signatures observed (Design model sim, 2026-08-19):** near-degenerate branches → tight distribution (Alligator, the familiarizer); well-separated branches + skill-movable mass → wide spread (Ghost, the teacher — the healthy shape); dominant un-blunt-able branch × long fight → heavy tail (Slime, the boss). Mods reweight the *measure*, not the branch values (mark t4 collapsed Ghost's distribution to 88/7/3/0).

**Named telemetry metric: turn-outcome autocorrelation** — IID branch draws mean nobody's using the lookahead; negative autocorrelation (eat-turns followed by kill-turns) is the measurable signature of conveyor planning.

**5. The repetition axis (owner + Design, 2026-08-20 — rotation authoring beyond the shape list):** *alternation taxes the move; repetition refunds it.* A repeated shape leaves the correct arrangement seated, freeing the turn's one verb — repeats are **authored dig windows** (the lookahead advertises them: "incoming: same" = a visible gift). But the refund is priced: only the **stable** answer survives the reroll (value-independent — RED-any floors a base-2 forever; the premium answer must be re-rolled into existence each round), and **parking the stable answer partitions the board** — the parked column is untouchable, so the dig surface shrinks to two dice. The two remaining digs are asymmetric: an offense dig (BASE↔MULT swap) leaves the park intact, pure upside; a **defense dig must unseat the park and reroll** — roll low and you lose BOTH branches, eating the shape raw. The asymmetry makes repeated beats structurally race-biased — §6.2's dominance watch applies: keep repeats a minority of rotation beats. Dramaturgy shorthand: flurry-flurry-spike = "two free digs, then the deadline you were digging for." Cast note: the parked column is Maggie holding the door while Sunny and Cindy gamble — the double-flurry beat is the three personalities as a tactical situation. The double heavy is the harsher twin (premium branch impossible vs base 5+: pay-or-race, no third option).

**6. The anti-sink rule & slot liberation (owner's play findings, 2026-08-21):** three doctrine-grade corrections from real runs against the framework:

- **Lows of 1–2 are anti-sinks — the premium branch dominates in practice.** §3.4's removal math (`min(anti, F−1) × other`) has two regimes and §6.2 documented the crossover, but play revealed which regime is COMMON: with enemy lows at 1–2 (most of the roster), cutting the low removes just `1 × high` regardless of anti — the floor eats the rest; all removable damage lives in the high factor. Vs `[2,6]`, anti 5: low-cut saves 6, high-cut saves 10. Players correctly converge on **countering strengths** ("the most DR you can get" — owner), i.e. premium-hunting: the biggest right-colored number to ANTI. The owner's original "counter the weak point, it's cost-efficient" read was the small-anti regime, which real hands rarely occupy. **Authoring lever:** lows of 1–2 = "premium or race, nothing between" *by construction*; if the low-cut read should ever be live, author lows ≥3 (mid-mid patterns like `[4,4]` are where the two cuts genuinely compete).
- **Kill-turn slot liberation — the race branch's second payout.** A dead monster doesn't counter, so the turn you can kill converts the ANTI die back into offense material or a free dig ("you get back the chance to slot in the evade as a number, or dig" — owner). The more premium-hungry defense is (see above), the bigger this liberation bonus — which compounds the race pull observed at every level of the game. Price race windows knowing take-0 is not their whole value.
- **Magnitude descent ≠ read rotation (the Spiral lesson).** A cycle that only slides magnitudes within one shape (mult 6→4→4) never changes the right ANSWER's color — the ANTI slot stays parked the whole fight (the owner's descending-mult easing hypothesis, disproven in play). §6.1's rotation doctrine, contrapositive-confirmed: to un-park a player mid-fight, the pattern must swap WHICH factor is high, not how high it is.

**Why this resolves the balance-volatility worry (owner, 2026-08-19):** the chaos lives in the *sample* (one turn — where the drama belongs); the levers act on the *distribution*, which is smooth. Violently random per event, precisely tunable in expectation — tune in distribution-space, let sample-space stay wild (§7.8's doctrine given its coordinate system).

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

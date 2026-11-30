# Session log — after the 10-23 catalogue delivery

Everything below is in `docs/modifier_dump.md` and `docs/modifier_catalogue.md`. Rulings also in the GDD and HISTORY. Order is the order it happened.

## Stability
- Pips added. Pips = saves, one spent per prevented drop, no refill (owner: a refill would be OP), dies at 0, base 1. **Stability pips** +1/+2/+3 is the suffix.
- **Stable guard**: while Stability is up and Red is blocking, Red +1/+2/+3.
- **Stable step**: same for Green while evading. Riposte fires on every deleted hit, so +N evasion is also +N strikes when both are up.
- **Stable pierce**: same for Blue while penetrating. Completes the anti-mode trio.
- Design proposed folding the three into one "ANTI die +N" card. Owner rejected: the folded card would be too strong, and Stability is hard to write mods for, so three narrow cards are intended padding.
- Stability at 5 pure.

## Puncture
- **Puncture echo** first filed as 25/50/100% chance to apply twice. Owner withdrew it. Refiled as: Puncture applies twice on the first 1/2/3 hits each round. Count op, deterministic.
- **Puncture temper**: more than 8/7/6 Puncture triggers in a round (echo counts, stacked Punctures count) → every Puncture +1 pip. First filed as cumulative across the fight; owner corrected to per round, checked at round end. With stack and echo the bar is easy, which is the point. No cap, bounded by fight length only.
- Puncture at 5 pure.

## Shield
- **Shield pierce** (owner flagged): while Blue is penetrating, wall ×2/×3/×4. Design numbers: Green at 8 → 32 wall at t3, discharge ×3 on an unspent 32 is a 90-damage round. Owner's intended scenario: strip is the anti mode that does nothing for your own HP, so the bigger wall is the price of taking the full pattern. Design: holds for the wall, breaks on discharge (pays unspent with no risk). Fix if sim agrees: discharge reads the pre-pierce wall.
- **Shield wall**: with at least three Shields on the board (owner corrected from "more than 3"), every die's minimum +1/+2/+3. Touches all three families: Red min is ignite's payload, Green's bad tail, Blue's floor.
- Shield at 5 pure.

## Volatility
- **Green to Volatility** (pop adds Green's current value) filed, then withdrawn ("feels off").
- **Volatility finisher**: also fires when the monster's HP is at or below the pop damage. An execute. Closes Volatility's stall window. Open: fires at first moment mid-planning, or at planning exit.
- Volatility at 5 pure.

## Ignite
- **RULING: ignite pips are +1 damage per tick on top of Red's minimum.** Flat-add shape like Shield, Puncture, Anti mark. Closes the pips pin in GDD §10 pin 14. Code flag: ignite appliers read pips as the whole damage, move to min + pips. HISTORY entry 2026-10-23 written.
- **Ignite pips** +1/+2/+3.
- **Ignite tempo**: ignite ticks +1/+2/+3 extra times per round. Design flagged it as the family top end (20 a round at t3 on min 2 + 3 pips). Owner then said "ticks +1/+2/+3 times if at least 3 ignites"; Design read that as a gate on tempo and rewrote it; owner corrected: keep the original tempo, and add a separate mod.
- **Ignite convergence**: with at least three ignites on the monster, each tick also adds Red's second-lowest element. Open: the [4]-alone collapse case has no second element. Stacked with tempo on a three-ignite board: 3 × (5+3) × 4 = 96 a round.
- Ignite at 5 pure.

## Resonance
- Owner asked if Resonance pips exist. Answer: no, Resonance has no named number.
- **Resonance pips** +1/+2/+3 to the detonation filed. Owner deleted it the same turn.
- **Resonance echo**: a detonation fires 1/2/3 additional times. Each is its own damage instance, so t3 is 4 × Blue per pair, and each extra detonation also fires Resonant flare and Resonant fuse.
- Resonance at 5 pure.

## State after fill
Every token at 5 pure except Lucky (2, five pre-10-20 entries waiting on a convert-or-drop decision). Open rulings gating pricing: monster positions (one or three), player-side mark (four mods wait on it), Shield's family (Blue cousin or any die), Resonance payload source.

## Best-case math (hand, no sim)
Owner asked for best-case damage per round per token, pure suffixes only. Assumptions: t3, max rolls, best four pure suffixes, three monster positions, baseline attack Red 4 × Green 8 = 32.

| Token | Per round | Channel |
|---|---|---|
| Ignite | 96 | bypasses anti and MULT |
| Puncture | 168 over the 44 base = 212 | ledger, evasion deletes hits |
| Vuln | 240 | ledger, armor cuts base first |
| Volatility | 24 to 72 | bypasses anti and MULT, needs re-placement |
| Resonance | 16 to 48 | ledger, needs re-placement |
| Shield | 426 (pierce + discharge) | ledger, no HP risk |
| Anti mark | 0 direct, zeroes chips | defense |
| Stability | 0 direct, holds the 32 baseline | enabler |
| Lucky | 0 direct | enabler |

Recorded in the dump's grammar pins.

## Owner's assessment and the structural read
- Owner: Volatility and Resonance are too weak for the work they take. Puncture and Vuln are roll-dependent, which is fine. Shield's number assumes no damage taken and is a real problem on monster turtle turns.
- Design: the Volatility/Resonance weakness is structural. Every other damage token stands and pays every round; those two are consumed when they pay, so their number is bounded by re-placement, and four generators cannot refill six positions. Options in order of least change: (1) re-arm instead of consume (pop restarts the fuse, detonated pair stays), fuse becomes a cooldown, per-round = payload ÷ fuse, and Green gets its setup token; (2) pay for patience, pop = Green's max × rolls survived; (3) flat payload raise (weakest).
- Shield: discharge reads the pre-pierce wall, or discharge pays only what was absorbed that round (reflect's twin), which removes the risk-free fire.
- Owner's framing confirmed: Volatility and Resonance spend suffix slots on making the engine fire at all; ignite spends all four on amplifying a standing engine. The consume rule is the cause, not the suffix lists.

## Process question
Owner asked whether monster HP scaling and a rough per-mod power outline should have come first. Design: the relative picture (standing vs consumed, which stat each scales with, Shield's risk-free fire) did not need HP. The absolute numbers need a yardstick, two lines in §8: rounds-to-kill for a rest fight and a boss at the baseline attack (roughly 90 and 250 HP). Then every table number reads as a fraction of a fight. Design offered to read current monster HP from the `.tres` files to start the yardstick from the build. Not yet done.

## Ignite amp question
- Owner: cut some ignite amplifiers; what else can ignite get when amp is off the table.
- Design: cut tempo first (it multiplies the whole output), keep convergence as the three-position card and pips as the named number. Non-amp kinds for a standing damage token: shape (where the damage goes: neighbour chip at half, lit chip reads −1), timing (ticks at planning exit too, lit chip's pattern shown one round further ahead), reaction (ticks when the monster places a token on itself, feeds on the boss ramp), conversion (detonate the ignite now for its remaining ticks, a verb on the token). Reaction and conversion give the player something to do.
- Owner: what if the number of amplifiers per token is limited. Design: it works, caps the multiplication and pulls the non-amp content into existence by rule. Costs: every suffix needs an amp tag ("raises damage per round of its own token"), the offer system must enforce it (refuse or show inert), and it does nothing for Volatility/Resonance. Cheaper version using an existing rule: all amps of one token modify the same named number, so only the highest applies (suffix tier rule + Puncture highest-only precedent). Cap of two if the feel is pips plus one multiplier; highest-only if the feel is one amp and the rest texture.
- No ruling yet on either.

## Not yet written anywhere but the dump
- Ignite tempo is still filed. The cut is proposed, not made.
- Re-arm for Volatility/Resonance is an option, not a ruling.
- Amp cap is a question, not a rule.
- Yardstick for §8 not written. Monster HP not read from the build.

# modifier_catalogue.md — every modifier on record (snapshot 2026-10-23)

One line per entry. Nothing here is priced or simmed. Full notes and open questions live in `modifier_dump.md`; this file is the index. Status: **anchor** = defined and referenced by canon · **intake** = owner idea, unpriced · **pre-10-20** = written under the retired per-mod clock model, needs a rewrite into trigger × target × token · **fold** = absorbed by another entry at the sanity pass.

Rarity (proposed 10-24, not yet tagged per entry): rare = gain grows with the token's own output, common = fixed ceiling, uncommon = bounded gain that needs a board state. Rule and the seven common dimensions in `modifier_dump.md` grammar pins.

Per-token template (owner 11-04, revised 11-09): 3 stack · 3 pips · 3 utility · 3 overwrite · up to 3 synergy · 1 spike (gated on penetrating). Damage retired as a role. Initial release: 1 per role and 2 or 3 synergy per token. Detail in the dump's grammar pins.

Ladder shorthand: t1..t3 = one rung per tier (tier cap 3, ruled 10-22). Scalar = tier is the number. Count = tier is the count. Binary = one rung.

## 1. Tokens (what a generator places)

| Token | Host | Pays | Duration | Status |
|---|---|---|---|---|
| Ignite | enemy chip | Red's minimum + pips per round, bypasses anti and MULT | none | anchor |
| Volatility | enemy chip (Blue, 10-25) | Blue's current value to HP when pips reach 6 | pips count up +1 per reroll (10-25) | anchor |
| Resonance | player die or slot (Green, 10-25) | Green's max when die and slot pair on commit, consumes pair | none | anchor |
| Lucky | player die | roll twice keep higher | ×N | anchor |
| Stability | player die (Green) | keep the current value when a roll would lower it, one pip per save, no refill, dies at 0 | until pips spent | anchor |
| Shield | player die or slot, or monster chip | wall = host die's current roll + pips each round, absorbs after anti cut, never spent | none | anchor, stall flag, monsters place it too |
| Vuln | enemy chip | first N hits each round doubled, pips refill at round start | none | anchor |
| Puncture | enemy chip | every hit +pips while alive (base 1); several may stand, only the highest applies | none | anchor |
| Anti mark | enemy chip | chip reads −pips (strip in token form) | none | anchor |
| Mark (Marker) | enemy BASE | −1 | none | fold → Anti mark |
| None | any | occupies, does nothing; erase / ward / cleanse / corpse | none | intake |
| Curse twins (☠mark, ☠Lucky, Min) | enemy | mirrored negatives of the above | — | intake, pre-10-20 |

Elementless: Shield, Vuln, Puncture, Anti mark, None. Family: Red = ignite, Green = Volatility and Stability, Blue = Lucky and Resonance.

## 2. Generators (prefix) — trigger × target × token

### 2a. Triggers

| Trigger | Shape | Ladder | Status |
|---|---|---|---|
| Every 5 / 4 / 3 rerolls | count | interval falls | intake |
| A die is the highest roll at round start | roll proc | — | intake |
| Swap die is R / G / B (the die you moved) | action | keyed | intake |
| Swapped die is R / G / B (the die displaced) | action | keyed | intake |
| Swap die came from BASE / MULT / ANTI | action | keyed | intake |
| Swapped die sat on BASE / MULT / ANTI | action | keyed | intake |
| Rotate | action | — | intake |
| Fight start | fight-start | — | intake |
| Monster has no tokens | board state | — | intake |
| Another token's event (Vuln pip spent, detonation, pop) | token event | — | proposed shape |
| While blocking / evading / penetrating (curated: block → ignite, Vuln, Shield; evade → Resonance, Stability, Puncture; penetrate → Lucky, Volatility, Anti mark) | action | keyed | intake (11-28) |
| Attacking with fire / lightning / cold (attack type = BASE die's color; token damage excluded) | action | keyed | intake, replaces color match (11-15) |
| BASE has the highest number at commit | roll proc | — | intake, "cannot be highest" unresolved |
| MULT has the highest number at commit | roll proc | — | intake, same |
| Every Nth commit | pulse | N | anchor (the pulse shape) |
| Die shows face ≥ k | roll proc | k drops at t3 | anchor (the roll-proc shape) |

Generator tier ladder: t1 random target · t2 aimed target (one variant) · t3 easier trigger. No t4.

### 2b. Targets

| Target | Band | Status |
|---|---|---|
| Random die or slot | random | intake |
| Random die · Random slot | random | intake |
| Occupied position | random | intake |
| Random empty die or slot · empty die · empty slot | random | intake, conflicts with avoid-occupied keystone |
| BASE / MULT / ANTI | aimed | intake |
| RED / GREEN / BLUE | aimed | intake |
| Monster BASE / MULT / ANTI | aimed | intake, first enemy-side target |
| Lowest die · Highest die | aimed | intake |
| Lowest slot · Highest slot | aimed | intake, needs tokens that want highest |

### 2c. Named generators still on record (pre-10-20 clock model)

Ember Counter · Stoke · Backdraft · Afterburn · Marker · Bullseye · Swap Mark · Swap Mark [T6] · Blue Sabotage [ANTI / MULT / BASE] · Green Lucky · Green Unlucky · Blank Shot · Counter-mark · Lucky / Max / Mark placer. Each is a trigger × target × token pair written before the shapes existed; rewrite into 2a × 2b or drop.

## 3. Suffixes (token effects) by family

### Ignite (Red)
| Name | Effect | Ladder | Status |
|---|---|---|---|
| Ignite pips | placed with +1..3 pips, each +1 damage per tick | scalar t1..t3 | intake, role pips |
| Ignite tempo | spike: while penetrating, ignite ticks +1..3 extra times per round | scalar t1..t3 | intake, role spike (11-04) |
| ~~Ignite convergence~~ | with 3 ignites up, each tick also adds Red's second-lowest | binary | deleted 11-27 |
| Ignite backlash | pays its damage when overwritten | binary | intake, role overwrite (11-04) |
| Ignite over Vuln | ignite that overwrites a Vuln is doubled for its whole life | binary | intake, role synergy (11-09) |
| Marked ignite | if the Red die carries a mark, each tick also deals the mark's value | binary | intake, needs player-side mark, role synergy (11-09) |
| Slow Cook | pips no longer expire | binary | dud under no-expiry ruling |
| Kindling | this slot's Red counts one face higher for ignite math | binary | pre-10-20 |
| Floor Fire | every 4th time Red's floor saves value → +1 base this fight | counter | pre-10-20 |

### Stability (Green)
| Name | Effect | Ladder | Status |
|---|---|---|---|
| Stability pips | placed with +1..3 pips, each one more save | scalar t1..t3 | intake |
| Stable floor | while this die has Stability, its minimum +1..3 | scalar t1..t3 | intake |
| Stable guard | while Stability is up and Red is blocking, Red +1..3 | scalar t1..t3 | intake |
| Stable step | while Stability is up and Green is evading, Green +1..3 | scalar t1..t3 | intake |
| Stable pierce | while Stability is up and Blue is penetrating, Blue +1..3 | scalar t1..t3 | intake |

### Volatility (Blue) — all entries retired 11-23, mods start from scratch under rework draft 3

| Name | Effect | Ladder | Status |
|---|---|---|---|
| Volatility pips | +2 / +4 / +6 max pips (pop die d6 → d8 / d10 / d12) | scalar t1..t3 | intake, role pips (11-25) |
| Volatility floor | with 2+ Volatilities, pop die minimum +1 / +2 / +3 | scalar t1..t3 | intake, role stack (11-28) |
| Volatility finisher (new) | pops without penetrating when the pop is lethal, even on placement | binary | intake, role utility (11-28), lethal reads the shown d6 |
| Lucky Volatility | with a Lucky on the board, pop die rolls with Lucky | binary | intake, role synergy (11-28) |
| Stable Volatility | with a Stability on the board, a Volatility keeps its value when the round-start re-roll is lower | binary | intake, role synergy (11-28) |

| Name | Effect | Ladder | Status |
|---|---|---|---|
| Volatility finisher | also fires when the monster's HP is at or below the pop damage | binary | intake |
| Blue to Volatility | pop adds Blue's max | binary | intake |
| Red to Volatility | pop adds Red's max | binary | intake |
| Volatility ×2 / ×3 | pop damage multiplied | scalar, 2 rungs | intake |
| Volatility decay | +1..3 extra pips per round | scalar t1..t3 | intake |
| Volatility early pop | pops at 5 / 4 / 3 pips | scalar t1..t3 | intake |
| Volatility short fuse | placed with 1..3 pips | scalar t1..t3 | intake |

### Resonance (Green, 10-25)
| Name | Effect | Ladder | Status |
|---|---|---|---|
| Resonance pips | each token +2 / +4 / +6 pips, so a pair adds +4 / +8 / +12 to the detonation | scalar t1..t3 | intake, role pips (11-28) |
| Resonance echo | while penetrating, a detonation fires 1..3 additional times | count t1..t3 | intake, role spike (11-28) |
| Resonance spread | on swap, 33/66/100% to copy onto the swapped die | scalar t1..t3 | intake, percent flagged |
| ~~Red to Resonance~~ | detonation adds Red's current value | binary | retired 11-28 |
| ~~Green to Resonance~~ | detonation adds Green's current value | binary | retired 11-28 |
| Resonance clash | swap die and swapped die both resonant → detonate on swap | binary | intake, mid-planning |
| Resonance rotation | two resonant slots + rotate → detonate | binary | intake, mid-planning |
| Resonant flare | every detonation also ticks ignite once | binary | intake, cross-family |
| Resonant fuse | every detonation gives Volatility +2..4 pips | scalar t1..t3 | intake, cross-family |
| Keep-one | one token of the pair survives detonation | binary | anchor note |

### Lucky (Blue)
| Name | Effect | Ladder | Status |
|---|---|---|---|
| Lucky pips | a Lucky rolls 1..3 additional times (3 / 4 / 5 rolls) | scalar t1..t3 | intake, role pips (11-28) |
| Parting Gift | an expiring Lucky rolls once more | binary | anchor |
| Underdog's Blessing | Lucky lands on the lowest-rolled die | binary | anchor (targeting, now a 2b target) |
| Compound Interest | every 5 connection in-fight → next Lucky +1 trial | counter | pre-10-20 |
| All In | every 4th gamble commit → gamble die gains Lucky ×1 | counter | pre-10-20 |
| Rabbit's Foot | Lucky on this slot expires 1 round later | binary | pre-10-20, duration tokens only |

### Vuln / Puncture / Anti mark / Shield (elementless)
| Name | Effect | Ladder | Status |
|---|---|---|---|
| Shield pips | placed with +1..3 pips, each +1 to the wall | scalar t1..t3 | intake |
| Shield pierce | while Blue is penetrating, wall ×2/×3/×4 | scalar t1..t3 | intake, owner flagged |
| Shield wall | with at least 3 Shields on the board, every die's minimum +1..3 | scalar t1..t3 | intake |
| Shield over mark | Shield overwriting a mark gains its value as pips | binary | intake, needs player-side mark |
| Shield discharge | unspent wall at round end deals that much damage ×1/2/3 | scalar t1..t3 | intake, Green ceiling flagged |
| Shield reflect | absorbed damage dealt back ×½ / ×1 / ×2 | scalar t1..t3 | intake |
| Puncture pips | placed with +1..3 pips, each +1 per hit | scalar t1..t3 | intake |
| Puncture fuse | every 3/2/1 Puncture hits give all Volatility +1 pip | count t1..t3 | intake, cross-family |
| Puncture with Vuln | Puncture bonus doubled while a Vuln is on the monster | binary | intake, needs 2+ monster positions |
| Puncture over Vuln | Puncture overwriting a Vuln is ×2/×3/×4 for its life | scalar t1..t3 | intake |
| Punctures stack | every Puncture on the monster applies | binary | intake, needs 3 positions |
| Puncture tempo | while Puncture is up, player MULT +1..3 | scalar t1..t3 | intake |
| Puncture echo | Puncture applies twice on the first 1..3 hits each round | count t1..t3 | intake |
| Puncture temper | more than 8/7/6 Puncture triggers in a round → all Punctures +1 pip | threshold t1..t3 | intake |
| Vuln weight | while Vuln is up, player BASE +1..3 | scalar t1..t3 | intake |
| Vuln bulwark | each Vuln pip spent → place 1..3 Shields | count t1..t3 | intake, hybrid, likely a generator not a suffix |
| Vuln compound | Vuln overwriting Vuln adds the old max pips to the new | binary | intake |
| Vuln convergence | with 2+ Vulns up, add the 3rd / 2nd / highest player die to BASE | rank t1..t3 | intake, needs 2+ positions, t3 flagged |
| Anti mark pips | placed with +1..3 pips, each −1 more on the chip | scalar t1..t3 | intake |
| Anti mark focus | doubled when the player's ANTI die is cutting its chip | binary | intake |
| Anti mark siphon | a mark on the player's matching slot gains the Anti mark's value | binary | intake, hybrid, needs player-side mark |
| Anti mark aegis | an Anti mark also places a Shield at ×1/×2/×3 wall | scalar t1..t3 | intake, hybrid, likely a generator, trigger timing open |
| Anti mark breach | an Anti mark also reduces a monster Shield by its pips | binary | intake |
| Anti mark compound | Anti mark overwriting Anti mark adds the old pips to the new | binary | intake |
| Anti mark bulwark | player ANTI +1..3 per Anti mark on the monster | scalar t1..t3 | intake |
| Volatility over Anti mark | Volatility overwriting an Anti mark starts with its pips | binary | intake, hybrid |
| Vuln exposure | Vuln's chip takes double the player's anti effect, floored at min | binary | intake |
| Vuln pips | placed with +1..3 max pips (hits doubled per round) | scalar t1..t3 | intake |
| Vuln burn | also deals Red's minimum | binary | intake, timing open |
| Swap grows mark | swapping a mark grows it +1..3 | scalar t1..t3 | intake, needs a mark value field |
| Mark pair | mark on both die and slot → value doubled | binary | intake, needs player-side mark |
| Bullseye | every 2nd mark deepens instead of placing | counter | pre-10-20 |
| Spread Pattern | marks also touch the adjacent chip at half | binary | pre-10-20, rare line |
| Hunter's Ledger | killing a marked daemon → +2 connection | binary | pre-10-20, run layer |

### General token effects
| Name | Effect | Status |
|---|---|---|
| Sticky Socket | tokens on this slot's die last +1 round | pre-10-20, duration tokens only |
| Token Reprieve | every pass → a random token does not expire this round | pre-10-20, duration tokens only |

## 3b. Damage-type mods (11-28)

| Name | Effect | Ladder | Status |
|---|---|---|---|
| Fire flood | attacking with fire → ignite deals as if 2 / 3 / 4 ignites were up | scalar t1..t3 | intake |
| Cold front | attacking with cold → next round's Volatility rolls are Lucky | binary | intake |
| Charged base | attacking with lightning → BASE +1..3 per Resonance on your board | scalar t1..t3 | intake, per-tier amount assumed |

## 4. Array mods (act on a die's outcome array; home undecided)

| Name | Op | Ladder | Status |
|---|---|---|---|
| Remove lowest | REMOVE lowest | count (t2 = two lowest) | intake |
| Remove highest | REMOVE highest | count | intake |
| Remove all 1s | REMOVE by selector | binary | anchor (Red innate) |
| Red innate upgrade | t2 also remove all 2s, t3 also all 3s | t2..t3 | intake (11-28) |
| Green innate upgrade | t2 ×2 two highest faces, t3 three highest | t2..t3 | intake (11-28) |
| Blue innate upgrade | t2 innate Lucky rolls 3 times, t3 4 times | t2..t3 | intake (11-28) |
| Copy highest | COPY highest | count (t2 = twice) | intake |
| Double / Triple highest | MULT ×2 / ×3 on highest | scalar | intake |
| ×2 highest | MULT | binary | anchor (Green innate) |
| Highest-die bonus | +1..3 to highest | scalar t1..t3 | intake |
| Lowest-die bonus | +1 to lowest, 1..3 times | scalar t1..t3 | intake, "times" unclear |
| Random-pair bonus | +1 to two random faces; t2 +2 to two / +1 to three, t3 +3 to two / +2 to three / +1 to four | two mixable axes, t1..t3 | intake, reworked 11-28 |
| Lowest to random (fight start) | ADD lowest's value to 2/3/4 random elements once | count | intake |
| Conditional pool (keyed per token) | while [token] is up (enemy-side: on the monster; player-side: on your board) → ADD 6; t2 7 / 6-6, t3 8 / 7-7 / 6-6-6 | two mixable axes, t1..t3, 9 keyed variants | intake, reworked 11-28 |
| Ignite scaling | +N to highest, N = enemy ignite pips | board read | intake |
| Ignite stacks to roll | +1 per ignite stack on the enemy | board read | intake, overlaps Ignite scaling |
| STEP | show the next element in own array | scalar (step 1, 2) | intake, needs a name |
| Add a 5 | ADD a 5, no tax; tier-up raises it (A) or adds another (B): t2 6 / 5-5, t3 7 / 6-6 / 5-5-5 | two mixable axes, t1..t3 | intake (11-28) |
| Insert 1-4-4 | ADD 1, 4, 4; each tier-up raises the faces (A) or adds one more (B): t2 1-5-5 / 1-4-4-4, t3 1-6-6 / 1-5-5-5 / 1-4-4-4-4 | two mixable axes, t1..t3 | intake (11-28) |
| Wild Growth | every 3rd Green 5+ → raise Green's lowest face this run | counter | pre-10-20 |
| Consolidate | at fight end, one face moves 1 toward the mean | binary | pre-10-20 |

## 5. Conditional roll mods (read the finished roll or an action)

| Name | Condition → effect | Ladder | Status |
|---|---|---|---|
| Reroll if not max | roll ≠ max → reroll once | binary | intake |
| Highest-roll double | this die is highest → ×2 | binary | intake |
| Swapped this turn → STEP | action | scalar | intake |
| Rotated this turn → STEP | action | scalar | intake |
| Passed this turn → bonus + hex | action | — | intake, unclear |
| Momentum | Green changed slots → +1 face this turn | binary | pre-10-20 |
| Launchpad | die rotating out of this slot → +1 this turn | binary | pre-10-20 |
| Anchor | die still here 3 commits → +1 face this fight | counter | pre-10-20 |
| Overclock | every 2nd natural max → +1 mult this turn | counter | pre-10-20 |
| Crest | first commit each fight → BASE counts as max | binary | pre-10-20 |
| Redline | a maxed die goes +1 beyond, then −1 next round | binary | pre-10-20 |
| Steady Hand | every 2nd Blue 1 → reroll once | counter | pre-10-20 |
| Hedge | every 3rd gamble commit → better of two | counter | pre-10-20 |
| Reinforced Socket | die here counts +1 face | binary | pre-10-20 |
| Mirror | every 4th commit → BASE shows daemon's BASE if higher | counter | pre-10-20 |
| Echo | every 3rd commit → repeat this turn's hit at half | counter | pre-10-20 |
| Time Debt | +2 base now, −1 next two turns | binary | pre-10-20 |
| Swap Insurance | every 2nd losing gamble → keep old value | counter | pre-10-20, preview conflict |

## 6. Defense line

| Name | Effect | Ladder | Status |
|---|---|---|---|
| Anti grows on block | on block, ANTI +1..3 | scalar t1..t3 | intake |
| Anti grows on evade | on evade, ANTI +1..3 | scalar t1..t3 | intake |
| Base grows on block | on block, BASE +1..3 | scalar t1..t3 | intake, side unclear |
| Evade grows (target unset) | on evade, +1..3 to an unnamed line | scalar t1..t3 | intake, owner to name |
| Block over 4 ticks ignite | a block > 4 in one hit → ignite ticks 1 / 2 / 3 | scalar t1..t3 | intake |
| Riposte | every evade that deletes a hit → strike back at BASE | binary | anchor |
| Perfect Guard | every 3rd deleted hit → +1 mult next turn | counter | pre-10-20 |
| Untouchable | round with zero damage → bank +1 base | counter | pre-10-20 |
| Bulwark | every 3rd round → this station's anti +1 | counter | pre-10-20 |
| Thorns | every 2nd hit on you → chip attacker 1 | counter | pre-10-20 |
| Shield Battery | every 4 damage armored → +1 integrity | counter | pre-10-20 |
| Strip Miner | every 2nd strip commit → +1 base | counter | pre-10-20 |
| Second Wind | every 2nd fight entered below half → +3 integrity | counter | pre-10-20 |

## 6b. HP (11-29)

| Name | Effect | Ladder | Status |
|---|---|---|---|
| Max HP (flat) | +5 per tier, no tier limit | scalar, endless | intake, exception to tier cap |
| Max HP (percent) | +10 / +30 / +60% increased | scalar t1..t3 | intake |

## 7. Run layer (combat-clean boundary, home undecided)

| Name | Effect | Status |
|---|---|---|
| Connection gained up | +20 / 35 / 50% connection gained | intake |
| Tracer | every kill → +1 connection | pre-10-20 |
| Hunter's Ledger | killing a marked daemon → +2 connection | pre-10-20 |
| Sidestep Scholar | every 2nd evade round → +1 connection | pre-10-20 |
| Warm Trail | every 2nd damageless room → next decay −1 | pre-10-20 |
| Scavenger | every 3rd kill → +1 part | pre-10-20 |
| Glitchfeed | every telegraph round survived → +1 to lowest face this fight | pre-10-20 |
| Deadline Dancer | commit while connection < floor+5 → +1 base | pre-10-20 |
| Retarget (room) | pick 1 of 3: a held generator gains or changes its t2 variant, run-only | intake, ruled as a room reward |

## 8. Counts

Pure suffixes per token (owner 10-22: hybrids do not count toward the per-token target of ~5). Shield 5 (pips, discharge, reflect, pierce, wall) · Volatility 5 (×N, decay, early pop, short fuse, finisher) · Resonance 5 (echo, spread, clash, rotation, keep-one) · Puncture 5 (pips, stack, tempo, echo, temper) · Ignite 5 (pips, tempo, convergence, backlash, marked ignite) · Lucky 2 (Parting Gift, Underdog) · Vuln 5 (pips, weight, compound, convergence, exposure) · Stability 5 (pips, stable floor, guard, step, pierce) · Anti mark 5 (pips, focus, breach, compound, bulwark). Hybrids on record: Puncture fuse, Puncture with Vuln, Puncture over Vuln, Shield over mark, Ignite over Vuln, Vuln burn, Resonant flare, Resonant fuse, Red/Green to Resonance, Blue/Red to Volatility.

Hybrids per token (owner 10-22: a hybrid counts once for every token it touches). Vuln 4 (burn, Ignite over Vuln, Puncture with Vuln, Puncture over Vuln) · Resonance 4 (flare, fuse, Red to, Green to) · Puncture 3 (fuse, with Vuln, over Vuln) · Volatility 4 (Puncture fuse, Resonant fuse, Blue/Red to, over Anti mark) · Ignite 3 (over Vuln, Vuln burn, Resonant flare) · Shield 2 (over mark, aegis) · Anti mark 3 (siphon, aegis, Volatility over) · Mark 2 (Shield over mark, Anti mark siphon) · Stability 0 · Lucky 0 · Anti mark 5 (pips, focus, breach, compound, bulwark).


Tokens 10 (+ None, curse twins). Triggers 11 shapes. Targets 23. Suffixes 32 named. Array mods 17. Conditional roll mods 18. Defense 13. Run layer 9. Of the ~100 named entries, 44 are pre-10-20 and need rewriting into the trigger × target × token model or dropping.

Loadout as stated 10-20: four gear pieces, each one generator + one suffix. Not yet in the GDD.

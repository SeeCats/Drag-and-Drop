# Launch roster — owner rulings 2026-12-08

The definite list for porting. Source: the 11-28 launch ruling ("the current token mods are the launch set"), the per-token status lines in `modifier_dump.md`, and the owner's answers on 12-08. Replaces "launch roster" as a pool. Moved into `docs/` by the Code session on 2026-12-09.

## Owner rulings 12-08

* Max token: deleted for now. If revived, it comes back as a special Lucky mod behavior. The code's Max interpreter, slot placer and "M" token are cut.
* Player-side mark: ships. It is the mark that adds +1dN (crit-tree-draft rev 2: a bonus die rolled at mark creation, its value visible all planning phase). Mark-dependent mods ship with it (list below).
* Lucky: Parting Gift ships. Rabbit's Foot does not.
* Parting Gift reworked (owner 12-08): fires when a Lucky is overwritten (Lucky has no duration, so expiry never happens) and acts on the token that overwrote it, enemy tokens included (Sun's Toxic). Legal under the overwrite rule (11-12): it changes the incoming token, adds none. Any synergy that results is intended for now (owner 12-08). Working reading, to confirm: the incoming token makes every roll it carries with Lucky (roll twice, keep the higher), e.g. a Mark's 1dN, or the host die under a Shield. Tokens with no roll (Stability, Resonance, Toxic) are unchanged. Lucky sits on player dice, so only tokens that land on player dice can trigger it.
* None token: not shipped for now.
* Scope: all token families ship. Owner reason: how progression feels depends on how many token families exist, because the family count sets how likely a run is to stack mods for one token. Porting a subset would test a different game.
* Old mark (code) and the Mark family (Marker, Bullseye): retired; Anti mark covers the enemy-side mark.

## Owner rulings 12-09

* **Riposte ships as a mod** (replaces the GDD's "every evade that deletes a hit strikes back" anchor): every 4 / 3 / 2 evades (t1 / t2 / t3), deal damage equal to the player's current BASE. A counter, so it previews as "next riposte in N". Open: what counts as one evade — each hit deleted by evasion, or each round committed with Green in ANTI (evasion mode). Working reading: each deleted hit, matching the old anchor.
* **Toxic is a monster-only token**: deals damage to the player equal to its pips. Sun places it. It lands on player dice (which is why Parting Gift can fire on it, 12-08). Open: when it deals damage (working reading: once per round while alive, like Ignite on the monster side) and whether anti reduces it (working reading: no, it bypasses anti like Ignite).

## Open (owner to rule before the mark port)

* Mark: base N (crit draft ladder was +1 → +1d2 → +1d4 by tier); what pips mean for it; whether the die re-rolls each round or stays at its creation roll; die-hosted and slot-hosted forms (crit draft: die mark travels with the die, slot mark stays; both apply additively when aligned); whether Conditional pool gets a Mark variant (10 variants instead of 9).

## Tokens (10)

Ignite · Volatility · Resonance · Lucky · Stability · Shield · Vuln · Puncture · Anti mark · Mark (player side, +1dN). Families: Red = ignite (fire). Green = Stability, Resonance (lightning). Blue = Lucky, Volatility (cold). Elementless: Shield, Vuln, Puncture, Anti mark, Mark.

## Suffixes by token

* Ignite: pips, tempo, backlash, over Vuln, Marked ignite, Fire flood.
* Volatility: pips, floor, finisher, Lucky Volatility, Stable Volatility, Cold front.
* Resonance: pips, echo, spread, clash, rotation, Resonant flare, Charged base.
* Lucky: pips, Parting Gift (overwrite form).
* Stability: pips, Stable floor, Stable guard, Stable step, Stable pierce.
* Shield: pips, pierce, wall, discharge, reflect, Shield over mark.
* Vuln: pips, weight, compound, convergence, exposure, burn.
* Puncture: pips, stack, with Vuln, over Vuln, tempo, echo, temper (cap pending).
* Anti mark: pips, focus, breach, compound (cap pending), bulwark, siphon.
* Mark: Mark pair; Swap grows mark (was blocked on a mark value field, which +1dN now gives).

## Generators

Trigger × target × token, tiers t1 random target / t2 aimed / t3 easier trigger.

* Triggers: every 5/4/3 rerolls · highest roll at round start · swap and swapped, keyed by color or slot · rotate · fight start · monster has no tokens · while blocking / evading / penetrating (curated pairings) · attacking with fire / lightning / cold · BASE highest at commit · MULT highest at commit.
* Targets: random position, random die, random slot, occupied, random empty (die/slot) · aimed: BASE/MULT/ANTI, RED/GREEN/BLUE, monster BASE/MULT/ANTI, lowest/highest die, lowest/highest slot.
* Vuln bulwark and Anti mark aegis move here as generators (trigger = token event); the token-event trigger shape needs the owner's ruling.

## Dice and stat mods

* Dice: Red / Green / Blue innate upgrades, Add a 5, Insert 1-4-4, Conditional pool (keyed per token), Random-pair bonus.
* Stats: Max HP flat (+5, no tier limit), Max HP percent (10/30/60%), base pierce, base accuracy (+1, no tier limit), Connection gained up (20/35/50%).

## Not shipping

Max token and Max family · None token · Rabbit's Foot · every pre-10-20 entry not listed above (Ember Counter, Stoke, Backdraft, Afterburn, Kindling, Floor Fire, Slow Cook, the clock-model Lucky and defense mods, slot furniture, weird shelf) · retired Volatility mods · Resonant fuse, Puncture fuse, Volatility over Anti mark · Red/Green to Resonance · deleted Ignite convergence.

## Code gap (from the code session, 12-08)

Code has mark, Lucky, ignite and Max. Lucky matches. Ignite runs the old model (chance placer, pips as the whole damage, expires) and must move to Red's minimum + pips with no expiry. Seven tokens are new to code, with new machinery: Volatility's pop die, Resonance pairing, the Shield wall, Vuln's per-hit doubling, enemy-side generators. Mark is in code but under the old model; it moves to the +1dN player-side form.

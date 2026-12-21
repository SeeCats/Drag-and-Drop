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

## Owner rulings 12-10

* **Generator grid: every trigger × target combination is available** for now (no curation per family yet). Tiers keep their meaning: t1 random target, t2 aimed, t3 easier trigger. Curated pairings can come later.
* **Mark (player, +1dN):** its pips are a 1dN roll; **N starts at 4 (1d4)** and mods can raise it (e.g. "+2 to max Mark pips" → 1d6). **The roll is re-rolled every round start**, in full view. **Conditional pool gets a Mark variant** (owner 12-10: 10 variants, not 9).
* **Vuln bulwark and Anti mark aegis grant shield, not Shield tokens** (owner 12-10): they add to the player's shield amount (the damage-blocking quantity, GDD §6), so they are suffixes, not generators. The token-event generator trigger is no longer needed.
* **Shield amount lasts only the round it is granted (default)** (owner 12-10). Anything that should carry over must say so.
* **Vuln bulwark:** +1 / +2 / +3 shield per hit Vuln doubles (owner 12-10).
* **Anti mark aegis:** every round, gain shield equal to the Anti mark's dice value ×1 / ×2 / ×3 (owner 12-10).
* **Anti mark rolls its value every round** (owner 12-10), like Mark: its pips are a die roll, re-rolled each round start. Open: its starting die size (working reading: 1d4, same as Mark).
* **Toxic's damage type is Green** for now (owner 12-10).
* **Growth token grows at commit** (owner 12-10), so a commit-time overwrite stops that round's growth. Still unconfirmed working readings: the +1 counts from next round; the growing colour is set on the mod, not carried by the token.
* **Generator triggers (owner 12-10):** each keyed swap variant (moved / displaced die by colour; moved-from / sat-on slot) is its own trigger with equal weight to every other trigger; no unkeyed swap. Anti-mode triggers are curated: blocking → Ignite, Vuln, Shield; evading → Resonance, Stability, Puncture; penetrating → Lucky, Volatility, Anti mark.
* **Build rulings (owner 12-10):** generator t3 is not done (t1 random, t2 aimed only); every "every N times" trigger is skipped for now, and so is Riposte; "monster has no tokens" is checked at round start; Volatility rolls when placed and re-rolls each round start (pops at commit while penetrating); each Shield token adds its host die's value + pips to the one shield amount, which lasts the round; Anti mark lowers a monster chip only to that chip's minimum (1 by default); no caps on Anti mark compound or Puncture temper.
* **Floor-at-own-minimum covers the player's factors only** (owner 12-10: always the case). The player's strip can cut the monster's ANTI to 0.
* **Token hosting (all tokens):** a token on a die travels with the die (swap, rotate); a token on a slot stays at its slot. A die token and a slot token in the same column both apply.

## Owner rulings 12-17

* **Hybrid mods unlock in offers** (owner 12-17, for now): a hybrid (a mod that reads two tokens, e.g. Ignite over Vuln, Lucky Volatility, Resonant flare) enters the offer pool only once the player holds, for each of its two tokens, a generator and a suffix. Example: Ignite over Vuln needs an ignite generator, a Vuln generator, an ignite suffix and a Vuln suffix (owner 12-17).
* **Dice mods are grouped by die colour** (owner 12-17): Red, Green and Blue dice mods are separate reward groups. Owner reason: a player building a colour's token family (Red = ignite, Green = Resonance and Stability, Blue = Lucky and Volatility) should feel the pull when that colour's dice mod shows up, through the payload law (ignite reads Red's minimum, Resonance Green's maximum, Volatility Blue's current value). Offer weighting between groups is still undecided.

## Owner rulings 12-16 / 12-17 (offers by family)

* **Family rooms:** a fight room's card shows one family beforehand, and its boon screen offers only that family's mods.
* **14 families:** the 10 token families, one dice family per colour (Red / Green / Blue: innate upgrade, Add a 5, Insert 1-4-4, Random-pair, Conditional pool for that colour), and one stat family. Icons: the die images for the dice families; a "%" placeholder for stats.
* **Screen:** a token family shows 1 generator + 2 suffixes (pip mods count as suffixes); dice and stat families show 3 mods.
* **Hybrid suffixes** (two token families) can show in either family's rooms.
* Working default (Code, not objected): a family that runs dry shows fewer cards; empty slots are never filled from another family.

## Owner rulings 12-18

* **Defense rework** (GDD §3.3): a monster's dice are fixed by colour, BASE Red, MULT Green, ANTI Blue. Its ANTI is always armor (cuts the player's BASE); no evasion from its ANTI die. The player's ANTI die cuts the monster's die of the same colour, which with fixed colours equals the old table (Red cuts BASE, Green cuts MULT, Blue strips ANTI), so penetrating stays Blue in ANTI.
* **Monsters have no damage types** (owner 12-18). Toxic's damage type is now none (owner 12-18, replaces Green from 12-10).
* **Base evasion stays** (owner 12-18): monster base evasion cuts the player's MULT on the floor schedule (+1 floor 2, +2 floor 3, +3 floor 4; owner 12-18); base accuracy stays as its counter.
* **Cheap Replica: cut** (owner 12-18).
* **Elite Ghost:** on ethereal rounds it places an Anti mark of −4 on the player's MULT (owner 12-18), replacing evasion 6. A monster token on the player's side, so it follows monster token timing: lands at round start, the player can overwrite it at commit, and overwriting it removes the cut that round. The player's MULT floors at its die's minimum.
* **Poly Switch reworked** (owner 12-18): every even round it places a token on itself that, if still there when it fires, is consumed and grants the monster a buff. Under monster token timing the player can overwrite the token at commit to deny the buff. Owner 12-18: the token lands on a random chip; the buff is +1 to the stat of the chip it lands on, so the player sees which stat will grow before committing; buffs stack for the rest of the fight. Pattern and HP carry over from the previous draft (owner 12-18): 4×2 armor 3 → 2×4 armor 3 alternating, HP about 40 (the old draft's values 4 and 2 swapping between BASE and MULT, now with fixed colours).
* **Evasion rounds become armor** (owner 12-18): every monster pattern that had evasion keeps its value as armor (Alien, upgraded Alien, Slime, Spiral, every build pattern with anti_type evasion).
* **Working readings confirmed** (owner 12-18): Parting Gift makes the incoming token roll with Lucky; the Anti mark's die starts at 1d4; Toxic deals its pips once per round and ignores the player's anti.
* **Parked for later** (owner 12-18): Mark's power and card text; connection budget and merchant pricing; offer weighting; upgraded Sun's and upgraded Alien's numbers; boss HP; Hello World; floors 2–4 rosters.
* **Code:** player side stays as the current element → slot mapping; monster side becomes fixed armor from a Blue ANTI die, with fixed colours per slot and no damage type. New: a monster-placed Anti mark on a player slot (Elite Ghost).

## Owner rulings 12-20

* **Vuln doubles before armor** (owner 12-20): a hit Vuln doubles is doubled first and then cut by armor, 2a − b, where it used to be cut first and then doubled, (a − b) × 2. Hits Vuln does not double stay a − b. Each doubled hit gains b. This gives the BASE side its own answer to armor (owner 12-18 asymmetry: monsters always cut BASE). Code item: `docs/inbox/2026.12.20_20.01_GDD.md`.

## Open (owner to rule before the mark port)

* Mark (base N, pips, re-roll timing and hosting ruled 12-10, see above): Conditional pool gets a Mark variant (10 variants instead of 9).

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
* ~~Vuln bulwark and Anti mark aegis move here as generators~~ withdrawn 12-10: they grant shield amount, not Shield tokens (see Owner rulings 12-10).

## Dice and stat mods

* Dice: Red / Green / Blue innate upgrades, Add a 5, Insert 1-4-4, Conditional pool (keyed per token), Random-pair bonus.
* Stats: Max HP flat (+5, no tier limit), Max HP percent (10/30/60%), base pierce, base accuracy (+1, no tier limit), Connection gained up (20/35/50%).

## Not shipping

Max token and Max family · None token · Rabbit's Foot · every pre-10-20 entry not listed above (Ember Counter, Stoke, Backdraft, Afterburn, Kindling, Floor Fire, Slow Cook, the clock-model Lucky and defense mods, slot furniture, weird shelf) · retired Volatility mods · Resonant fuse, Puncture fuse, Volatility over Anti mark · Red/Green to Resonance · deleted Ignite convergence.

## Code gap (from the code session, 12-08)

Code has mark, Lucky, ignite and Max. Lucky matches. Ignite runs the old model (chance placer, pips as the whole damage, expires) and must move to Red's minimum + pips with no expiry. Seven tokens are new to code, with new machinery: Volatility's pop die, Resonance pairing, the Shield wall, Vuln's per-hit doubling, enemy-side generators. Mark is in code but under the old model; it moves to the +1dN player-side form.

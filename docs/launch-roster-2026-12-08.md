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

## Owner rulings 12-21

* **Resonance: both tokens deal damage** (owner 12-21): when a pair detonates, the die token and the slot token each deal Green's max plus their own pips, as two damage instances. A base pair now deals 16 on the base array (was 8). Pips add the same total as before. It is still one detonation (owner confirmed 12-21), so echo repeats it (both instances each time) and Resonant flare ticks ignite once per pair, not per token. Applies to Resonance clash and Resonance rotation too (owner 12-21): the two die tokens on a swap, or the two slot tokens on a rotate, each deal damage. Reason (owner): Resonance cost more than expected (two placements, pairing, and the arrangement it forces). Code item: `docs/inbox/2026.12.21_17.34_GDD.md`.

* **Generators never read die values** (owner 12-21, GDD §5): retired triggers "a die is the highest roll at round start", "BASE highest at commit", "MULT highest at commit" (and the roll-proc shape); retired targets lowest / highest die and lowest / highest slot. Every remaining trigger is known when the move is staged, so generator previews are exact. Underdog's Blessing (Lucky lands on the lowest-rolled die) loses its form. Code item: `docs/inbox/2026.12.21_23.11_GDD.md`.

* **Generator triggers tiered by rate** (owner 12-21; rates are for a player choosing uniformly among the 9 moves: pass, 2 rotates, 6 swaps): Ignite, Resonance and Volatility get the 33% triggers (the arrangement triggers: colour in ANTI, colour in BASE). Every other token gets the 22% triggers (the keyed swap triggers and rotate), except Shield, which moves to the 11% tier with Mark (owner 12-21). Mark and Shield get the 11% triggers: one exact move out of the 9 (owner 12-21: pass, a rotate, or a named swap such as Red with Green). By count: pass is 1/9; one rotate direction is 1/9 (rotate either way is 2/9); one ordered swap, "pick Red, drop on Green", is 1/9 (Red and Green either way round is 2/9). Ruled (owner 12-21): one direction only, so each Mark trigger is exactly 11%: pass, rotate in one named direction, or one ordered swap ("pick Red, drop on Green", the reverse does not count). Rotate in either direction stays a 22% trigger for the other tokens. Added 12-22 (owner): ordered swaps keyed by slot ("pick the die on BASE, drop on MULT"; 6 variants, each 1/9) join the ordered colour swaps ("pick Red, drop on Green"; 6 variants) in the 11% tier. This replaces the 12-10 curated anti-mode pairings (blocking → Ignite / Vuln / Shield and so on) and the "every trigger × target" grid for these tokens.

## Owner rulings 12-22

* **New generator trigger: colour in MULT** (owner 12-22): "MULT holds the Red / Green / Blue die" at commit, one variant per colour. An arrangement trigger, known when the move is staged, about 33% per round under random play, so it sits in the 33% tier with colour in BASE and colour in ANTI (Ignite, Resonance, Volatility). Colour matches token as in the other two arrangement triggers (owner confirmed 12-22): Red → Ignite, Green → Resonance, Blue → Volatility. Wording (owner 12-22): the 33% tier keeps its flavour verbs ("attack with fire", "block / evade / penetrate") because mods will be written on those verbs. Open: the verb for colour in MULT.
* **One generator per token** (owner 12-22): a player holds at most one generator for each token type. Offers (owner 12-22): once you hold a token's generator, generator offers for that token always come as an upgrade to the one you hold (what the upgrades are is still being worked out, owner 12-21). Gear (owner 12-22, for now): if worn gear carries two generators for the same token, only the one in the earlier gear slot counts (owner 12-22).

* **Anti mark aegis retired for now** (owner 12-22): "every round, gain shield equal to the Anti mark's die value ×1 / ×2 / ×3" leaves the launch roster. It granted shield every round with no token to spend.
* **Shield wall retired for now** (owner 12-22): "with 3+ Shields, every die's minimum +1 / +2 / +3" leaves the launch roster. Context: Shield is too strong (a standing wall makes stalling free).
* **Resonance generator upgrade: one die and one slot** (owner 12-22 evening, design, not for code yet): an upgrade that makes the Resonance generator place two tokens per firing, explicitly one on a random die and one on a random slot. Part of the owner's per-token rework of the target upgrade ("generate two tokens"); the general ×2 form for other tokens is not ruled.
* **Resonance generators always target "random die or slot"** (owner 12-22): never "random die" only or "random slot" only. Reason: with one generator per token, a die-only or slot-only Resonance generator could never make a pair.
* **Shield is consumable** (owner 12-22): a Shield gives its wall (host die value + pips) for one round, then it is consumed. Blocking over a fight now depends on how often the Shield generator fires. Shield discharge and reflect pay at most once per Shield. Open: whether monster-placed Shields follow the same rule.
* **Conditional pool retired** (owner 12-22): "while [token] is up, add a face to this die" is too hard to make legible. If it comes back, it comes back as a token. The 12-22 direction to reuse fight start / "monster has no tokens" as conditions on dice mods loses its home with it (it relied on this card's lit/unlit display).
* **"Reroll" means only the swap's reroll** (owner 12-22); the round-start roll is a "roll". Card text can say "When Red rerolls" / "When BASE rerolls". Lucky's wording (owner 12-22): "best of N". A Lucky token is "best of 2"; its pips upgrades read "best of 3 / 4 / 5". Lucky's extra rolls never count as rerolls.
* **Displaced-colour swap triggers cut** (owner 12-22): "the displaced die is Red / Green / Blue" goes. "When Red rerolls" (you picked Red) stays as the 22% colour trigger; its ease upgrade "When Red is in a swap" covers the displaced case. The 22% tier is now 9 swap variants plus rotate.
* **Ease upgrade** (owner 12-22, ruled 20:34): each generator trigger has one eased form, about double the chance under random play. One step only; ease stops there (33% tier tops out at 66%, no 100%). Code item: `docs/inbox/2026.12.22_20.34_GDD.md`.
  * 33% → 66%: colour in ANTI → colour not in MULT; colour in BASE → colour not in ANTI; colour in MULT → colour not in BASE.
  * 22% → 44%: "When Red rerolls" becomes "When Red is in a swap"; "When you swap out of BASE" and "When BASE rerolls" both become "When a swap touches BASE" (the two cards share one eased form, owner 12-22).
  * 11% → 22%: ordered colour swap → that pair either way; ordered slot swap → that slot pair either way.
  * Pass, rotate left and rotate right (each 11%) all upgrade to "When no die rerolls" (pass or any rotate, 3/9; owner 12-22). A triple, accepted: giving up the reroll is a cost in itself. "Rotate either way" leaves the 22% tier (owner 12-22), so every 22% trigger needs a swap. Consequence the owner wants: a Mark or Shield on a named swap (eases to 22%) can fire in the same round as the 22% tokens (Vuln, Stability, Puncture, Lucky, Anti mark); a Mark or Shield on pass or rotate (eases to 33%, "When no die rerolls") never can, and pairs with Ignite, Resonance and Volatility, whose arrangement triggers fire on any move.
* **"Every N rerolls" retired permanently** (owner 12-22): a counter trigger would need its own UI to show the count, so it will not exist.
* **Fight start and "monster has no tokens" triggers retired** (owner 12-22): neither fits the ease upgrade (their rate does not come from the player's move). Direction (owner 12-22): reuse both as conditions on buffs (dice and similar mods), e.g. "at fight start" or "while the monster has no tokens", not as generator triggers. No mods written yet.
* **Pips move from suffixes to generators** (owner 12-22): the "+1 pips" suffixes are retired as suffixes and become an upgrade path for generators (the generator places its token with more pips). This gives the one-generator-per-token upgrade offers their first content. All nine pips suffixes move (owner 12-22); forms in the generator upgrades line below.

* **Generator upgrades: three types** (owner 12-22): pips (the generator places its token with more pips), ease (the trigger fires more easily, e.g. an 11% trigger widened to 22%, parked idea from 12-21), and target (where it lands, the old t2 aim). Replaces the 10-20 ladder (t1 random target, t2 aimed, t3 easier trigger). An offer for a held generator is one of these three. Owner 12-22:
  * The three types are separate: each has its own levels.
  * Ease has no special cap for Mark and Shield: they can reach the 33% tier. It is an investment, and a near-100% rate for a committed player is accepted.
  * Pips covers every token. Most read "+1 / +2 / +3 pips". Volatility reads as its pop die, 1d6 → 1d8 → 1d10 (1d6 is the base; the old suffix went to d12). Resonance reads +2 / +4 / +6 Resonance. Lucky reads as "best of N": the base token is best of 2, and its three upgrades are best of 3 / 4 / 5 (owner 12-22).
  * Open: what target upgrades offer (owner still thinking).


## Owner rulings 12-25

* **Volatility nerf: pop die is 1d4 by default** (owner 12-25, was 1d6). Average pop roll 3.5 → 2.5; with Blue's average about 3.1, an average pop goes from about 11 to about 8. Pips path stays two upgrades (owner 12-25): 1d4 (base) → 1d6 → 1d8. Volatility floor unchanged for now (owner 12-25), though at t3 it makes the d4 a constant 4.

## Owner rulings 12-26

* **Hosting rework (owner 12-26, in progress, not for code yet):** die tokens are permanent; slot tokens are non-permanent (one round). The die and slot icons already differ, so the board shows which is which.
* **Shield becomes slot only** (owner 12-26): no die-hosted Shield. Consistent with the 12-22 consumable ruling (one round of wall, then gone). Shield's wall still reads the die sitting in that slot.
* **Resonance rework** (owner 12-26 / 12-27): the Resonance die token is permanent. Each round it makes a one-round slot Resonance on a random slot. When the Resonance die sits in the column of a slot Resonance at commit, it detonates: only the die token deals damage (Green's max + its pips, 8 on base dice), and the die token is consumed. Replaces the 12-21 both-tokens rule (16) and the 12-22 "random die or slot" target and "one die and one slot" upgrade idea: the generator now places the die token only. Pips upgrade is +2 / +4 / +6 per detonation. Working readings, to confirm: the slot copy appears at round start (so the player can plan the move); each Resonance die makes its own copy. Code item: `docs/inbox/2026.12.27_00.26_GDD.md`.
* **Mark is no longer a token family** (owner 12-26): it appears only as a temporary bonus (a one-round slot token). No Mark generator family; the 11% tier is Shield alone. Mods that need a die Mark lose their basis: Mark pair (die + slot), Swap grows mark, Marked ignite (Mark on the Red die). Shield over mark and Anti mark siphon read a slot Mark, so they can still happen. Open: what places the temporary Mark (the 12-25 idea of buff generators, e.g. "while penetrating, a one-round +2 on BASE").
* **All suffixes retired for now** (owner 12-26): every token-effect mod leaves the offer pool, hybrids and the damage-type mods (Fire flood, Cold front, Charged base) included. They return one at a time, each reworked to fit the new hosting (permanent die tokens, one-round slot tokens). What stays: generators with their pips and ease upgrades, dice mods, stat mods. Gear (owner 12-26, for now): a gear piece is any two mods. Riposte is retired permanently (owner 12-26), not part of the suffixes that return.
* Open: monster chip tokens under this rework.

## Owner rulings 12-29

* **Lucky and Stability become slot tokens** (owner 12-29): both retire as die tokens and exist only on slots, so they last one round like every slot token (12-26). Settles the 12-25 question of retiring them as token families. Consequences: Lucky's "no duration, never spent" rule (12-08, 12-09) ends, since a slot token expires each round; the player's permanent die tokens are now Resonance alone. Both are temporary bonuses only (owner 12-29): no generator family for either, the same standing as Mark.
* **Slot Lucky when its die does not reroll** (owner 12-29, ruled): the die standing on the Lucky slot rolls once at commit and takes the new value only if it is higher. When the die is the swap's reroll, Lucky works as before (roll twice, keep the higher). This commit roll does not count as a reroll: "When Red rerolls" and "When no die rerolls" ignore it (the 12-22 definition stands, reroll = the swap's reroll). The preview shows the odds and the range, not the outcome (owner: "that much is ok").
* **Slot Stability** (owner 12-29): the die standing on the Stability slot cannot roll lower than its current value. It covers one roll, whichever comes first: the swap's reroll at commit, or the next round's roll of all dice (owner: the round-start roll is the intended case). After that one roll the token is gone (owner: "blocks and bye-bye"), whether or not the roll came up lower. Replaces the 12-21 form that cost a pip per hold. Use: a good roll placed on the Stability slot is carried into the next round.
* Open after these rulings: nothing in the game places Lucky, Stability or Mark yet. The source of temporary bonuses is undecided (12-26 open item; candidates on record: a permanent token making a copy, residue of a consumed token, laid by a hit, laid by the monster).
* Ideas filed the same day in `modifier_dump.md`, Owner inbox, not rulings: charge token, pair token comparing two dice, decaying tokens, Clone.

## Owner rulings 12-30

* **Trigger tiers changed** (owner 12-30; first written as thoughts on 12-27). Replaces the 12-21 / 12-22 tiers and the 12-22 colour matching (Red → Ignite, Green → Resonance, Blue → Volatility):
  * 33%: Vuln, a colour in BASE (was 22%). Puncture, a colour in MULT (was 22%). Keyed by slot: each token has one card per colour.
  * 22%: Ignite and Resonance, the swap triggers (both were 33%). Anti mark stays.
  * 11%: Volatility, ordered colour swaps that include Blue (was 33%). Shield stays.
  * No generator reads the colour in ANTI.
* **Ease for Vuln and Puncture** (owner 12-30): one extra colour, picked by the card at random ("when you attack with fire or cold"). Replaces "colour not in ANTI" and "colour not in BASE". Other eased forms are unchanged.
* **Token room cards** (owner 12-30): token not held, three different triggers. Token held, its possible upgrades (pips, ease), then other triggers of the same tier fill up to three. A changed trigger keeps the pips tier, the ease and the target (Code reading). Replaces "1 generator + 2 suffixes" (12-17) while suffixes are retired.
* **Families: 11** (from 12-26 and 12-29): Mark, Lucky and Stability have no generator and no room.
* **Resonance working readings built as written** (12-27): the slot copy appears at round start, and each Resonance dice makes its own copy, rolled separately.
* **Evening rulings, 12-30 (owner, filed by Design):**
  * **Charge orb, new token.** Sits on a player die (a die token: permanent, one per die, shares the dice with Resonance). Every commit it deals damage equal to that die's current number, ignoring armor. Generator: 33% tier, the ANTI cards (a colour in ANTI, one colour per card). This replaces "No generator reads the colour in ANTI" above; the slot layout is now BASE Vuln, MULT Puncture, ANTI Charge orb. Icon `combat/effects/modifier/charge_orb/charge_orb.svg`, white. Not ruled: pips. Code item `docs/inbox/2026.12.30_20.20_GDD.md`.
  * **Ignite is retired.** Not ruled: for now or for good. The 22% tier is Resonance and Anti mark.
  * **Monster die tokens and monster slot tokens** are two kinds. For now every current token on the monster is a monster die token (permanent until consumed or overwritten), so nothing changes in play and the monster slot layer is empty. Closes the 12-26 open item on monster tokens under the hosting rework.
  * **What places temporary bonuses:** mods under each token family of the shape "if you have this token and you do this, a temporary bonus lands on that slot". "Have" means a token of that family is on the board at that moment (owner). They take the place the suffixes had. No single mod ruled yet; owner's example: Lucky on ANTI if you have a Resonance token and ANTI rerolls. Closes the 12-26 and 12-29 open item on the source of Mark, Lucky and Stability.
  * **Trigger cost, owner's intent:** a trigger should force moves that are a little inefficient (less damage, or more chip damage taken). Two Volatilities popping in one commit is questionable to the owner, not ruled; he calls it a symptom of having no suffixes.
  * Parked the same day: gear slot per floor (`modifier_dump.md`); floor 2 boss drafts A and B (in chat, not filed).
* Undecided: the Ignite buff (built as +1 pip, a tick of 3 on base dice); which swap triggers go to Ignite and which to Resonance (built as all nine for both); Volatility's cards (built as all four Blue swaps, since a fresh room shows three different triggers).

**Anti mark becomes slot-only (owner 2026-12-31)**
Anti mark retires to a slot token, the same way Lucky and Stability did on 12-29. It has no generator and lasts one round.
Design's reading, to confirm: it sits on a monster slot and lowers that monster number by its 1d4, never below 1. That makes it the first monster slot token.
Open: what places it. No mod places it yet.
Open: the 22% tier now holds only Resonance.
Handed to Code: docs/inbox/2026.12.31_09.50_GDD.md.

**Shield becomes slot-only (owner 2026-12-31)**
Shield retires to a slot-only token with no generator. Its effect is unchanged: it blocks its column's die value plus pips for one round, then it is used up.
After this, every generator places a permanent die token (Vuln, Puncture, Volatility, Resonance, Charge orb) and every slot token is a one-round bonus placed by a suffix (Lucky, Stability, Mark, Anti mark, Shield).
Open: what places it. No mod places it yet, so no token gives defence until suffixes are built.
Open: the 11% tier now holds only Volatility.
Handed to Code: docs/inbox/2026.12.31_09.50_GDD.md.

**Gear points to its mods (owner 2026-12-31)**
A gear piece holds a pointer to each of its mods in a mod catalog, instead of a stored copy, so a change to a mod reaches pieces already owned. If a whole-variant catalog is too large, a generator may be split into chunks. A pointer that finds nothing grants the passive "none", a default passive that grants nothing. That is what an owned piece shows when its mod is retired. With a chunked generator, one missing chunk makes the whole generator none. Optional: kinds of none that name what was missing.
Handed to Code: docs/inbox/2026.12.31_16.26_GDD.md.

**Landing order of slot tokens (owner 2026-12-31)**
Slot tokens that land on the same slot in one commit land in this order, and the last one stays: Stability, then Mark, then Shield. The owner's reason for Shield last: the player then chooses between keeping the Stability or the Mark (do not reroll that slot) and taking the Shield (reroll it).
Undecided: where Lucky, Anti mark and Clone stand.
Recorded in GDD §5. Handed to Code: docs/inbox/2026.12.31_16.26_GDD.md.

**Ignite returns (owner 2026-12-31)**
Ignite is back with a new rule; the retirement of 12-30 was for the old ticking Ignite. It has a generator in the 22% tier. It is a monster slot token on a random monster slot and lasts one round. It deals Red's minimum times the number of Ignites generated this fight. Pips raise how quickly it escalates.
Design's readings, not confirmed: the nth Ignite deals (Red's minimum + pips) × n; it deals its damage once, on the commit that places it; the count resets with the fight.
Its two suffixes: the count starts 1 / 2 / 3 higher; an Ignite that spawns on a monster slot whose die has a token generates a Shield token.
Owner 19:44: in the 22% and 11% tiers a token's generator should relate to its colour or slot; Ignite is generated by activities of the Red die. Open: which Red activities besides "Red rerolls"; whether Resonance moves to Green activities.
Generator families are six again: Vuln, Puncture, Charge orb (33%), Resonance, Ignite (22%), Volatility (11%).
Handed to Code: docs/inbox/2026.12.31_19.07_GDD.md.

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
* Shield: pierce, discharge, reflect, Shield over mark. (Pips moved to the generator 12-22; wall retired 12-22.)
* Vuln: pips, weight, compound, convergence, exposure, burn.
* Puncture: pips, stack, with Vuln, over Vuln, tempo, echo, temper (cap pending).
* Anti mark: pips, focus, breach, compound (cap pending), bulwark, siphon.
* Mark: Mark pair; Swap grows mark (was blocked on a mark value field, which +1dN now gives).

## Generators

Trigger × target × token, tiers t1 random target / t2 aimed / t3 easier trigger.

* Triggers: swap and swapped, keyed by color or slot · rotate · while blocking / evading / penetrating (curated pairings) · attacking with fire / lightning / cold · MULT holds Red / Green / Blue (12-22). (Value-reading triggers retired 12-21.)
* Targets: random position, random die, random slot, occupied, random empty (die/slot) · aimed: BASE/MULT/ANTI, RED/GREEN/BLUE, monster BASE/MULT/ANTI. (Lowest/highest targets retired 12-21.)
* ~~Vuln bulwark and Anti mark aegis move here as generators~~ withdrawn 12-10: they grant shield amount, not Shield tokens (see Owner rulings 12-10).

## Dice and stat mods

* Dice: Red / Green / Blue innate upgrades, Add a 5, Insert 1-4-4, Random-pair bonus. (Conditional pool retired 12-22.)
* Stats: Max HP flat (+5, no tier limit), Max HP percent (10/30/60%), base pierce, base accuracy (+1, no tier limit), Connection gained up (20/35/50%).

## Not shipping

Max token and Max family · None token · Rabbit's Foot · every pre-10-20 entry not listed above (Ember Counter, Stoke, Backdraft, Afterburn, Kindling, Floor Fire, Slow Cook, the clock-model Lucky and defense mods, slot furniture, weird shelf) · retired Volatility mods · Resonant fuse, Puncture fuse, Volatility over Anti mark · Red/Green to Resonance · deleted Ignite convergence.

## Code gap (from the code session, 12-08)

Code has mark, Lucky, ignite and Max. Lucky matches. Ignite runs the old model (chance placer, pips as the whole damage, expires) and must move to Red's minimum + pips with no expiry. Seven tokens are new to code, with new machinery: Volatility's pop die, Resonance pairing, the Shield wall, Vuln's per-hit doubling, enemy-side generators. Mark is in code but under the old model; it moves to the +1dN player-side form.

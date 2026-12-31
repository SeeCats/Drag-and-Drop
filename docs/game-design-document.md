# K CUP DAEMON HUNTER — Game Design Document
---

## 0. Design Principles

**Combat**
0. Sim before you ship a number. The math is extremely volatile and unintuitive at times.
1. Full-information game. Every preview is exact; no hidden RNG manipulation; no displayed number is ever false.
2. Every gamble is chosen by the player.
3. Simple input, but very different result depending on the choice.
4. Rewards are always shown on the preview before commiting. What will come in the preview maybe rng.
5. All triggers are things the player does or sets up (a move, an arrangement), never a hidden chance ("35%") and never a running count that needs its own display (owner 2026-12-22, replaces "all triggers are counted").
6. Decision-relevant information is pushed onto the ui at the moment.
7. Any input with a dominant answer is automated away.

**Run**
Three stresses on three clocks: 
Cognitive (per turn, capped by short fights)
Attrition (Hp and Connection management)
PowerUp (What is the power up you want? Can you manage to beat the boss without this modifier)

---

## 1. What the game is

**Genre.**
Single-player persistent-gear extraction-crafter with roguelite mechanics as toolkit. (Rogue Looter)
A partial build-reset run game. 
Turn-based tactical puzzle combat.

**Platform.**
Steam-first, landscape, PC. 

**How to play**
The player and monster both have a red, green and blue dice and a BASE, MULT and ANTI slot. The player's dice roll every round. The monster's dice are set by its pattern list, no roll (§6).
Each dice is always on a slot. (One dice per slot)
During the planning phase a player can swap two dice's locations, do a rotation that moves all the dices or do nothing and commit exactly as is.
At the end of the planning phase the dice on anti reduces one of the opponents stats depending on its color (red base(armor), green mult(evasion), blue anti(pen))
The amount reduced is equal to the current_roll of the dice. It cannot reduce a stat below 1, and it cannot reduce the opponent's stat below the lowest face of the dice sitting in that slot.
After that then Base * Mult damage is exchanged between the player and the monster.
When any of the two takes damage, hp is reduced equal to the damage taken.
If any of the two's hp is reduced to 0, the opponent wins.
When exchanging damage player damage is always dealt first. And if the player kills the monster, the monster doesn't hit back.


**Rogue Looter**
It is a rogue lite that has a different progression system where rather than unlocking a tree you get gear you can use.
Instead of gear being a static drop you have no control over on what drops the gear grants you 2 of the modifiers you gained throughout this run.
Because of this getting powerful in the run is simultaneous to crafting better gear.



---

## 2. Fiction

**Premise.**
A single hunter dives into cyberspace to hunt DAEMON-level glitches — processes detached from any terminal, no interface, no user, running beneath the interaction layer.

**Theme change (owner 2026-12-22, lore to come).**
The single hunter is replaced by a party of three. In combat the three stand in the slot row, and each one's role follows her slot: the front rank (ANTI, nearest the monster) transforms into the defense mechanism, the back rank (BASE) transforms into the weapon, and the middle (MULT) operates the two. Read on the mechanics: the weapon sets the size of each hit (BASE), the operator sets how many times it fires (MULT), and the defense is the anti die. A girl's colour is her die's colour. The premise line above is out of date until the lore is written.

**Bestiary = malware.**
Monsters embody universally hated digital experiences; no lore has to earn "kill this". Archetypes stay generic, never branded. Naming law applies hard: popup swarm → flurry/repeat rounds; bloatware → guarded wall; ransomware → locks a die/slot until paid; memory leak → buff-self each round; spyware → marks you; DAEMON boss telegraph → "FORCED RESTART IN 3…". Daemons are the villain's incomplete drawings of humans (hands, eyes, mouths).

**Antagonist.**
The desire sensor: an AI that learns human desire by listening to reactions when RNG screws people. Its research is just-noticeable-difference experiments on injustice — the per-person threshold where manipulation still reads as bad luck. Endgame: predict emotion before it happens; governments are clients. Every daemon caught is a labeled example; the hunter is the discriminator in its training loop.

**Re-skins.**
Extraction = jacking out. Hunt/bounty/mark/leads grammar survives. Mods are software mods; forge = compiling; shared HP = link integrity. Fellow hunters = the broker and trader.

Open: §2 body (the girls'-own-story page) unwritten.

---

## 3. Combat

### 3.1 Board
Two rows, three columns. Action row is fixed furniture: BASE (damage per hit) · MULT (number of hits) · ANTI (defense), left to right, never moves. Dice row: three dice, one per column, one each of RED / GREEN / BLUE. Dice move; slots never do. Layout on screen: hunter left vs mark right (ui-spec v3).

Each round: `BASE = value of the die in the BASE column`, same for MULT and ANTI. `anti_type = element of the die in ANTI`.

### 3.2 Verbs
Values re-roll fresh at the start of every round; element and arrangement persist.
- **Rotate** (safe): shift the whole dice row cyclically. Nothing re-rolls.
- **Swap** (risky): exchange two dice; the die you picked up re-rolls. Shown as `?` with a range/scenario preview until commit.
- **Pass**: confirm the current hand. Legal by default.

One verb per turn, staged with live preview, revertible until Confirm. Commit resolves the round; swap's re-roll and all counted triggers fire on commit.

### 3.3 Defense mode = element in ANTI
| Element in ANTI | Reduces enemy's | Mode |
|---|---|---|
| RED | BASE | armor |
| GREEN | MULT | evasion |
| BLUE | ANTI | strip |

Strip is player-only. Monsters carry armor or evasion, never strip. This is an authoring rule, not a code rule: no monster pattern puts BLUE in its ANTI slot.

**Defense rework (owner ruling 2026-12-18, replaces the table above when built).**
A monster's dice are fixed by color: BASE Red, MULT Green, ANTI Blue. Its ANTI is always armor: it cuts the player's BASE. Monsters have no evasion from their ANTI die and no damage types. The player's ANTI die cuts the monster's die of the same color, which with fixed monster colors is the same as the table above (Red cuts BASE, Green cuts MULT, Blue strips ANTI). Monster base evasion stays: it cuts the player's MULT (owner 2026-12-18), and base accuracy counters it. Reasons (owner): the player always knows which of their slots gets cut (BASE), BASE and MULT become asymmetric, and the anti read is done by looking at the screen (match colors) with no table to remember.

### 3.4 Resolution
Both sides hold `[base, mult, anti, anti_type]`. Player's anti reduces the monster's targeted factor; monster's anti reduces the player's; both attacks resolve as `base × mult`. Floors: no factor drops below 1; a player-side factor never drops below the minimum of its die's final array (the floor-at-own-min law — a die can only be reduced to what it could roll). Hits lost to a MULT cut show MISS; value lost to a BASE cut shows BLOCKED. No randomness in resolution.

Removed damage = `min(anti, factor − 1) × other_factor`. Consequence: the right ANTI element depends on the enemy's roll and your anti value, and inverts between low-anti and high-anti regimes. This is the read; the preview surfaces it so the player never computes it.

### 3.5 The knot
Three values, three elements, three slots, all competing. The die whose value you want in BASE is the die whose element you may need in ANTI. Choosing a defense mode costs a specific value elsewhere. Monster anti selects the sub-game: meaningful anti → the trilemma; high anti → strip-or-survive; zero anti → race.

### 3.6 Feedback
The dopamine is in the resolve step: verdict as final-value arithmetic ("Deal 4 × 3 = 12") before any number needs parsing. Flash test: look away 300 ms, recall verdict / dice / mode only. Stillness law: idle motion means change; feedback via absence of motion.

---

## 4. Dice

**A die is a multiset of outcomes.**
Base [1,2,3,4].
A roll is a uniform pick. The array is the odds; the loadout screen shows the full array and a live histogram. Combat die zone shows no numerals (Open: sparkline spike-test). Inspect (controller/touch), not hover, for the outcome list; nothing decision-critical lives only there.

**Innates** (fixed per element, take their verb's stage)
- RED — remove all 1s → `[2,3,4]`, mean 3.0. The floor die (ignite reads its minimum). Its old "threshold procs" family is retired with number-based generators (owner ruling 2026-12-21, §5).
- GREEN — ×2 the highest → `[1,2,3,8]`, mean 3.5. The spike die; priced as a ceiling die. "The highest" is one face: on a tie only one of the tied faces doubles (owner 2026-12-25; e.g. Random-pair making `[1,3,4,4]` gives `[1,3,4,8]`).
- BLUE — innate Lucky (roll twice, keep higher), mean 3.125. Innate ≠ token: never expires, never fires token effects. Innate Lucky happens inside the roll and never feeds REROLLED reactions.

Dual-element dice = two innates at two stages. Rarity band, not starter.

**Lucky ×N**
Roll N+1 times, keep the highest. Stacks in trials (frequency), never magnitude; capped by the die's ceiling. A Lucky token carries no number: one token = +1 trial while alive. Owner ruling 2026-12-29: Lucky exists only as a slot token and lasts one round. If the die standing on the Lucky slot is not the swap's reroll, it rolls once at commit and takes the new value only if it is higher. That roll does not count as a reroll.

**Pipeline — six fixed stages**
`ADD → REMOVE → MAP → MULT → COPY → FINAL`. Stage is derived from the verb; nothing per-mod to author. **COPY moved after MULT (owner ruling 2026-09-30, sim-backed):** copies act on the die's post-multiplier faces, so copy-highest duplicates GREEN's doubled 8 — this is what makes copy verbs the spike die's signature family (t1/t2 sim: green 31.9%/47.7% clears vs ~15/18% on red/blue; pre-MULT copy would collapse to a plain add). Note the pricing consequence lives with the proc-pricing law. Gear and run mods share one pipeline. Innates take their verb's stage. Add-before-multiply. Re-staging gear is a veteran unlock, shown on the card. **Speed survives inside a stage**: stage is the primary ordering axis; a speed value orders mods within a stage. Open: speed vocabulary undefined (count, names, glyph); the v2 "no order exists inside a stage" rule is amended by this ruling — within-stage simultaneity applies only among equal-speed mods.

**Inside a stage.**
Distinct ops apply simultaneously on the stage's input: REMOVE = union of selections; MAP = sum on shared targets; MULT = product. Positional selectors take one element; value selectors take all. "Second highest" = sorted position. Ties are free. "The highest" counts as positional (one face), so a tie doubles once (owner 2026-12-25). Parked: "×2 every face tied for highest" as a late, build-defining mod (owner 2026-12-25).

**Undecided: stacking of identical mods.**
v2 says identical mods merge to a count (remove-lowest ×2 = remove the 2 lowest). The prior same-name highest-wins law says a second copy is suppressed. Owner has parked this; nothing builds on either until ruled.

**Hybrids**
are cards, not ops. Each clause goes to its verb's stage. Clauses must read in stage order (naming gate).

**Result-stage mods are procs**
Condition + flat payoff only. Conditions on the roll ("if ≥ A", "if odd") or on the action ("if swapped/rotated/passed"). Never a per-element remap. Preview per chip = `(elements satisfying condition) / (array length)` + payoff. Multiple procs = multiple chips.

**Collapse.**
A 1-element array is legal; zero variance is a build you pay 3–4 mods for. RED reaches `[4]` in 2 acquired mods — Open: price or privilege.

**Face-list literacy.**
A die is read by its faces. When an array is multimodal the preview shows a scenario pair ("5 or 30"), never a range implying a middle that can't happen.

---

## 5. Mods, tokens, and their laws

**Prefix / suffix**
(Owner 2026-12-26: all suffixes are retired for now and return one by one; until then a gear piece is any two mods, see §7.5.)
Prefix = token generation (a placer). Suffix = token effect (what a token does, how long it lasts, where it lands). A gear piece is one prefix and one suffix, so every piece carries its own generator. A suffix with no matching prefix anywhere on the four-slot loadout is legal and does nothing until one arrives; the loadout screen shows it as inert. Which host a token sits on, a dice or a slot, is a property of the token, and the token icon is drawn at the dice's top-right corner or the slot's bottom-left corner accordingly. (Ruled 2026-10-20. The 08-05 version classified the mod by host instead of the token; `modifier_dump.md` "Prefix / suffix redefined" has the ladder and the candidates this replaced.)

**Generators never read die values (owner ruling 2026-12-21).**
A generator's trigger and target read only the player's move, arrangement, the board's tokens or a count, never a rolled number. Retired: the roll-proc trigger ("die shows face ≥ k"), "a die is the highest roll at round start", "BASE / MULT holds the highest value at commit", and the lowest / highest die and slot targets. Reason: a trigger or target that reads a value can depend on the swap reroll, so its placement preview could not be exact before commit (§0 rule 1); every remaining trigger is known when the move is staged.

**Generator rate tiers (owner ruling 2026-12-30, from the owner's 12-27 thoughts).**
A token's generator rolls its trigger from one rate tier. Rates are for a player choosing uniformly among the 9 moves (pass, 2 rotates, 6 swaps).
- 33%: Vuln (a colour in BASE), Puncture (a colour in MULT) and Charge orb (a colour in ANTI; owner ruling 2026-12-30 evening, replaces "no generator reads the colour in ANTI"). The ANTI card is paid for in defence: to fire it you defend with the card's colour.
- 22%: Resonance and Ignite (one keyed swap: the picked dice's colour, its starting slot, or its landing slot). Ignite was retired on 2026-12-30 and returned on 2026-12-31 as a new token: a one-round token on a random monster slot that deals Red's minimum times the number of Ignites generated this fight; pips raise the step. Anti mark was here until 2026-12-31, when the owner made it a slot-only token with no generator.
- 11%: Volatility (one ordered colour swap that includes Blue). Shield was here until 2026-12-31, when the owner made it a slot-only token with no generator.

Ease raises 33% to 66% by adding one extra colour, picked at random by the card; 22% to 44%; 11% to 22%, or to 33% for pass and rotate.
Ignite moved down from 33% and gets a buff in return. Undecided: the buff. The build uses +1 pip on every Ignite, which matches the lower rate under random play (2 × 33% = 3 × 22%).
Undecided: which swap triggers belong to Ignite and which to Resonance. The build lets both roll all nine.

**The token law.**
Everything visible is a token at a position: glyph (effect) + pips (value). The remaining duration is never drawn on the token (owner ruling 2026-12-30). One per position. Tokens apply every round while alive. **Tokens do not expire by default** (ruled 2026-10-20), except on the player's slots, where every token lasts one round (owner ruling 2026-12-26). A token expires only when its definition names a duration; such a token consumes 1 duration per tick (per round by default; Volatility ticks per roll, the round-start roll included). Tokens die three ways: expired (duration tokens only), overwritten (strict newest-wins, no merge), consumed. Every death fires a cause-tagged trigger. A token without a duration dies only by overwrite or consumption. The board wipes at fight end, both sides. Setup lives inside a fight and never reaches the next one (ruled 2026-10-13; matches the build). Procs roll at round start in full view. Positions are the capacity cap; no rule needed.

**Landing order of slot tokens**
When more than one slot token lands on the same slot in one commit, they land in this order and the last one stays: Stability, then Mark, then Shield (owner ruling 2026-12-31). So a Shield replaces a Mark or a Stability, and a Mark replaces a Stability. Undecided: where Lucky, Anti mark and Clone stand in this order.


**Curse law.**
Curses are never merchandise and never random loot. Two species: price-tags (the drawback half of an elected keystone; never erasable alone) and afflictions (inflicted by elected risks; always erasable for a price). Possessions are otherwise clean.

**Stacking across names.**
Within a name, no compounding (undecided, see §4 for the identical-mod question); across names, contribution. Push an axis further by authoring another distinct source, never by letting copies compound. An optimal build must read as a composition, never a count.

**HP highest-wins.**
Max-HP mods come as +X flat and X% increased; within each type only the highest instance applies; the two types combine `(base + best flat) × (1 + best %)`. Negative HP riders stack freely (the house caps your armor, never your bet). Suppressed instances render visibly inert.

**Proc-pricing law.**
Rate × expected effect ≈ constant per family, exchange rates from sim (mark ≫ ignite > lucky). Targeting rungs: random < slot-hosted < lowest-die. Host is a power axis: die-hosted tokens see the roll and travel; slot-hosted are blind territory realized through arrangement.

**Clock laws.**
Copies of clocked effects auto-stagger; ripe clocks auto-fire.

**Die primitive.**
If it generates value, it's a die. Bonus dice roll at creation, visible all planning phase.

**Element-theme law.**
One content family per element: RED = fire/ignite (floor, threshold), GREEN = Stability/Resonance (spike, arrangement), BLUE = fortune/Lucky/Volatility (smoothing, delayed burst). Lucky and Stability exist only as slot tokens, last one round, and have no generator: they appear only as temporary bonuses, like Mark (owner ruling 2026-12-29). The die standing on a Stability slot cannot roll lower than its current value on its next roll, the swap's reroll or the next round's roll, whichever comes first; after that one roll the token is gone. Ignite reads Red's minimum. Resonance reads Green's maximum and Volatility reads Blue's current value (owner ruling 2026-10-25, swapped from 10-08: the token that needs two placements pays the bigger number). Resonance (owner ruling 2026-12-27, replaces the 12-21 two-instance rule): the die token is permanent and makes a one-round slot Resonance on a random slot each round. When the Resonance die sits in that slot's column at commit, it detonates: the die token alone deals Green's maximum plus its pips and is consumed. Shield lands on slots only (owner ruling 2026-12-26). Elementless tokens: Vuln, Puncture, Anti mark, Shield. Definitions in `modifier_dump.md` anchors. Riposte is retired permanently (owner ruling 2026-12-26; it was never built). Toxic is a monster-only token (owner 2026-12-09): it deals damage to the player equal to its pips. Open details for both in `launch-roster-2026-12-08.md`.

**Mod-target architecture.**
Content is data (`.tres`); game code never names content; no new hardcoded content lists. Closed enums (Element, Trigger, the verb set) are accepted mod walls.

**Content intake.**
`modifier_dump.md` is the unpriced firehose, and the five tree drafts (`crit-tree-draft.md`, `hp-tree-draft.md`, `ignite-tree-draft.md`, `max-tree-draft.md`, `reroll-tree-draft.md`) are its older siblings. Nothing in any of them is canon until the sanity pass (pricing vs proc curve, stage/speed, P/S classing, naming gate, degenerate-counter audit, preview-exactness).

---

## 6. Monsters and bosses

**A monster's pattern is three dice in three slots (owner ruling 2026-09-27).**
A pattern is a value and a color for each of BASE / MULT / ANTI, e.g. values (1, 2, 3) with colors (blue, green, red). The monster does not roll. Each round it shows the next pattern in its list as dice sitting in its slot row, the same picture the player's side shows. The color in the monster's ANTI slot sets its defense mode the same way it does for the player. Code flag: `Pattern` gains a color per slot and drops `anti_type` as a separate field.

**A monster is a rotation, not a stat-block.**
`pattern_list` is cycled in order; a monster's identity is that sequence, not one round's numbers. The player always sees the monster's current pattern before committing. This rule is non-negotiable. No permanent next-pattern label on the screen; a telegraph is a token placed on the monster's own chip that the player can see. Open: Full rotation on the inspect card.

**Monster lists per floor (owner ruling 2026-11-30).**
Each floor has an easy list and a hard list. The first five rooms of a floor, counting every room, draw fights from the easy list; every later fight room draws from the hard list (owner 2026-12-09, was the first two fight rooms). Reason: floor-one monsters lost their threat once the first mods came online; the hard list arrives as the build does. Model: Slay the Spire's weak and strong hallway pools. Rough count per floor: about 3 easy and 4–5 hard monsters.

**Monster families (owner ruling 2026-11-30, revised 2026-12-09).**
Each floor gets an entirely new batch of monsters. Families live inside a floor: the hard list holds upgraded versions of the easy list's monsters. An upgraded version keeps its family's signature (round shape or special rule) and adds one new behavior; numbers alone never make a new version (monster-book: magnitude-only change reads as the same fight). A monster may come back on a later floor, but that is not a design goal. Floor 1: `monster-list-2026-12-09.md`.

**Threat shapes** (per round, strung into rotations) Heavy · Flurry · Guarded · Spike · Fragile. Authoring math in `monster-book.md`. A static rotation is a deliberate rest fight. Guardrail: a line dominant within a fight is pacing; a line dominant across fights is a balance failure.

**Bosses get harder every round and kill you if you wait.**
Three parts, all using existing systems: (1) the lethal attack is shown one round ahead as a token on the boss's chip, and a correct arrangement always survives it; (2) each round the boss places a buff token on one of its own chips (BASE / MULT / ANTI) — its stats never rise silently; the player can delete a boss buff by placing their own token on that chip, because a newer token replaces the older one; (3) ordinary rounds between. Multi-life: zeroing a life skips the boss's next pattern, resets it into the next phase, wipes its whole board (player's board never wipes), no damage overflow across the break. Fight length = lives × how fast the boss buffs itself; that rate sets rounds per fight, which is the rooms↔rounds constant.

**Shield is a quantity, and some monsters have it (owner ruling 2026-10-22).**
Shield is a wall on a side: it absorbs that side's incoming damage after the anti cut. A player Shield token gives its wall for one round and is then consumed (owner ruling 2026-12-22, replaces "is never spent, and lasts until its source goes"). The Shield token is the primary source of shield, on either side, but not the only one. Some monsters generate shield on their own chips, by token or by their own rule. A monster token occupies a monster position and is overwritten by the player's placements under newest-wins. Shield from another source is a number in the ledger and is reduced by effects that say they reduce shield (Anti mark breach is the first).

**Kill-threshold band.**
When a kill threshold is shown, target N such that the gamble lands in the 50–83% band for ~95% of race-eligible turns. Open: Re-derive on the v2 arrays.

**Difficulty is honest-intimidating.**
The player should judge ~50/50 and win ~90% because a competent line survives, never because a number lied.

---

## 7. The run

Owning doc for tiers, gates, and the floor spine: `gear-tier-architecture-2026-08-25.md` + amendment. Room grammar: `room-book.md`.

### 7.1 Dock
Declare the base (the item the run's offers attach to; it stays equipped and active during the run) → elect hazard types → three voyage offers (biome/skew · boss tier + threshold X · dossier size · first room reward · bounty) → pick → one gear install → depart. Elected hazards may only make the run harder, never easier; gear can never change the leak or the floor rise. A hazard changes a rule or a behaviour (e.g. "connection only from fights"); it is never a flat percentage penalty.

### 7.2 Frontier
After every cleared room: exactly three next-room cards (threat, reward, connection payout). Skip or reroll costs a full tick. One step of sight at every scale; steer the distribution, never the path. Never add full-map visibility.

### 7.3 Connection: the run's clock, wallet, and score
Connection : Represents the connection to the net and is the second p 

One number, three jobs: threshold score, clock, wallet.
- Gain: a cleared room's previewed payout, on clear. Nothing in-fight or per-round. Boss kills pay 0 connection; their payment is the bounty.
- Leak: every tick (advance, skip, reroll) costs a flat, fluctuating, previewed amount. It does not grow.
- Threshold: connection ≥ X → a boss card enters the frontier; it drops back out if you leak below X. The boss rerolls from the floor's boss pool on every room step after the threshold, repeats allowed (owner ruling 2026-12-21, replaces "one mark per floor, rolled at run start"): a build weak to one boss can wait for one it is better equipped for, paying the tick. Boss rewards are meant to tempt players into hard matchups, which needs the bounty preview on the boss card (§7.5, not built).
- Pursuit floor: starts at 0 and rises every tick by an escalating pre-rolled, previewed die (room n rises 1..2n; the rise is steeper on each deeper floor, carried from legacy descent spec 2026-08-06 and confirmed by owner 2026-11-17: room n rises 1d(2n) on floor 1, 1d(3n) on floor 2, 1d(4n) on floor 3, 1d(5n) on floor 4; from room 16 on the rise is doubled, owner ruling 2026-11-15, so a floor stretched by connection-gain mods ends near room 20 at most instead of near 28). Checked at the frontier after the room's payout (the grace: you may enter a room below the floor and the kill re-warms you). Connection below floor → the trail is cold → forced extraction (banks what you carry, ends the run). Unmoddable world constant; guarantees every run ends.
- Wallet: every spend visibly trades hunt progress. Sale-noise: selling finds permanently raises the leak's mean. Re-mark is retired as a currency spend: aiming at the summit is done by clearing rooms (§7.5), which is connection-priced by construction — every tick raises the floor.
- Run-start connection is an issued dossier, never saved.

As built (floor one, first-pass, unsimmed — `floor_one.tres`, `run_state.gd`): dossier 5 · threshold 25 · leak 1–3 · floor rise room n = rand(1, 2n) · fight payouts 8–9 · campfire payout 5 and heal 30% of max integrity · player max integrity 20 · frontier never shows the same room twice (owner 2026-12-17) · fight clear → pick-1-of-3 boons from the floor's 10-mod pool. Not yet in code: descent, voluntary extraction, sale-noise, broker/trader counters, re-mark, parts, item assembly. Open: The build still rolls boon tiers 8/4/2/1; the tier ladder (§7.5) supersedes that.

### 7.4 Rooms
Crafting rooms (offers, accept-or-refuse, all skippable) · retarget rooms (pick 1 of 3: a held generator gains or changes its t2 aim, this run only) · resource rooms · broker (secrets: blood integrity→connection, healing connection→integrity at a strictly lossy spread, cleansing, mod buying, sells) · trader (goods, mod-for-mod barter) · elite (raise/weaken the boss or take a token) · boss. Shops are staged: purchases are a preview until you leave the room; leaving commits the basket; any random result is rolled before you enter or after you leave, never while purchases can still be cancelled. Every offer previews its cost against connection, leak, and floor.

### 7.5 Gear tiers and grants
Offers per name are held+1; no same-tier duplicates; rooms cap at t3. Worn normal t4 forks a family into rare lines; worn rares gate keystones and duos (tierless, boss-only). Per-floor whole-offer reroll ration on room offers. Nothing enters run-state unelected.

**The boss bounty (owner ruling 2026-09-26).**
Baseline: only the final boss grants gear. A gear piece is any two mods (owner ruling 2026-12-26, for now; was one prefix + one suffix, suffixes are retired for now), **both drawn from the mods you acquired this run.** The piece is two of your run mods. The boss card previews the exact pair. If you don't want it, clear another room: the bounty rerolls on the next frontier (priced by the tick — leak paid, floor risen — never by a currency). Once additional boss floors are unlocked (the meta-tree depth node, §1), every boss before the final one grants a **powerful mod** instead of gear — same preview on the card, same reroll-by-another-room. The boss itself rerolls on every room step too (owner ruling 2026-12-21, §7.3), and its bounty with it. Any room is a reroll tick, campfire included — its price is the small payout (5 vs 8–9 for a fight). **Mods not selected are deleted at extraction.** You take exactly two mods home. **Dilution is intended:** every accepted offer widens the set the bounty draws from, so refusing a mod that would make you stronger, to keep the draw narrow, is a real decision the design keeps. It holds only while the bounty draw is uniform over accepted mods; a weighted draw would erase it (Open: pin when pricing).

### 7.6 Extraction and descent
Run-accepted mods are active from pickup; the final bounty picks two of them (§7.5). Extract at any voluntary exit: the item banks. Push deeper: three deeper voyage offers, same target slot. The eligibility window (boss tier ≤ mod tier ≤ base tier) is shown before every decision that moves it; ineligible finds stay live all run and sell. Integrity carries down; it is the depth limiter. Death forfeits the item; the POOL is untouched.

### 7.7 Introduction schedule
Run #1 teaches the spine only: rooms → connection → mark → extract. Everything else (blood, selling, elite rooms, curses, cleansing, descent) is a room type or broker service that is added to the floor's room offers only after the player has met its prerequisite in an earlier run. One grammar (pick-1-of-3 everywhere), one alphabet (glyph + pips + ×N), and the fiction teaches.

---

## 8. Pacing and tuning doctrine

Never peak two of the three stresses (§0) at once. Rest fights are pacing; every fight a knot is a snackable failure. HP is spendable currency, not only a meter. Costs the player plays through beat costs they carry; risked cost / certain reward beats certain cost / risked reward; never a total loss. Tune the shape of the outcome distribution, not the level. Offense erodes tension faster than defense; floor-capped defense self-balances; flat +N to all stats is the trap. Take the location of a player complaint, discard its prescription.

**HP is a kill threshold, not an attrition bar (owner 2026-10-28)**
By design a fight reads as chip damage (4, 8, 6) until a roll opens a spike (32) that ends it. Monster HP is sized against the spike, not against average damage: a rest fight dies to one spike after some chip, a boss life needs a spike plus setup. The kill threshold shown on screen is roughly remaining HP ÷ the partner factor (legacy §7.10), and §6's 50–83% band governs it. Consequences for tuning: damage past the remaining HP is wasted, so a mod is measured by how much it raises the per-round kill probability and how early the first kill chance arrives, never by its best-case round. Steady damage lowers the threshold, holding a high roll keeps a missed spike alive, and defense buys more spike chances. Yardstick to set: rest-fight HP around 1 to 1.5 × the baseline spike (Red 4 × Green 8 = 32), boss life per phase to be set with the first boss ramp.

---

## 9. Presentation

**UI**
— `ui-spec.md` v3. Hunter left, mark right. Mark's committed chip row above, hunter's staged row below, column-aligned. Six-rung brightness ladder Void → Deep → Dim → Readout → Bright → Peak; white is flashes only. Color is never the only signal. Left-handed mirror; adjustable bloom without hiding information.

**Art**
— `art-direction-2026-09-06.md`. Neon lineart, tapered strokes on the void; allegiance by curvature (hunter curves, daemon segments/facets); tri-color element identity at equal chroma is the only color on a mono-green screen; omission grammar; author-don't-filter.

**Audio**
— Open: wholly untested. Score one combat loop + one commit sound before further content canon.

---

## 10. Open pins

1. Undecided: identical-mod stacking: merge-to-count vs highest-wins (§4).
2. Speed vocabulary inside a stage: count, names, glyph.
3. COPY cap 2: two copies or two instances total.
4. FINAL stage semantics.
5. Green pricing vs Red/Blue at equal rarity.
6. Campaign acts/dungeons as an onboarding wrapper — deferred, still a maybe (legacy §7.1–7.3).
7. Rooms↔rounds constant — declare by shipping the first boss ramp.
8. Hunter design; wing rig.
9. Notebook p4–7 untranscribed. §2 body rewrite.
10. Modifier dump sanity pass.
11. Spikes: audio, 64px capsule, bestiary N=5.
12. WHITE element: still in the enum, no role. Decide or cut.
13. Conditional-op grammar, token-law amendments (tick source per family; purchased overwrite exception), element-theme update for Volatility, spawner shapes (roll proc / action proc / pulse, clocks retired), tier grammar (scalar = N, count = count, binary = one rung; ladder height per name, **capped at t3 (ruled 2026-10-22; exceptions with no tier limit: flat max HP, base pierce, base accuracy, owner 2026-11-29)**; no dud rungs; a copy offered to a name already at t3 is refused at the offer). All drafted in `modifier_dump.md` under "Spawner shapes", "Tier grammar" and "Grammar pins". Proposed, awaiting the owner's ruling into §4/§5.
14. Array mods and stat mods have no class under prefix/suffix (lean 10-22: run-only, the payload law makes every array mod a token mod). Monster token positions: one or three (five tokens live there, pricing of all five waits on it). Shield's family. Player-side mark definition (four mods depend on it). Closed: Resonance payload source (Green's max, 10-25); generator t4 (tier cap 3, 10-22); ignite pips (+1 damage per tick, 10-23). All in `modifier_dump.md`.
15. Parked (owner, 09-26): a run's difficulty rating caps the tier of mods you can bring home (e.g. below rating 20, no t6 rare mods). Not reconciled with the eligibility window or the elite-room dial; difficulty rating = the sum of the elected hazards' assigned values (owner 2026-11-17).
16. Unexplored (owner, 2026-12-10): modifiers that fire when a token lands. Almost every token-event mod so far fires on overwrite, spend, or detonation; the landing moment is a design space the roster has barely used (only Volatility finisher and Anti mark siphon touch it).

---
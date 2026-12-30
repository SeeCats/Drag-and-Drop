# Monster list — 2026-12-09

Every monster on record: the six in the build, and the drafts and owner rulings from 2026-12-02 to 12-04. Pattern format: BASE×MULT, then anti value and type (armor cuts the player's BASE, evasion cuts the player's MULT). Build numbers read from `character/monster/*/*.tres` on 2026-12-09. Nothing here is simmed.

**Defense rework (owner 2026-12-18, GDD §3.3):** monster dice are fixed by colour (BASE Red, MULT Green, ANTI Blue); ANTI is always armor; no evasion from the ANTI die; no damage types; base evasion stays. Every evasion round below becomes armor at the same value (owner 12-18). Elite Ghost's ethereal rounds now place an Anti mark −4 on the player's MULT instead of evasion 6. Poly Switch reworked 12-18: every even round it places a token on itself that is consumed to grant the monster a buff; the player can overwrite it at commit to deny the buff (owner 12-18: random chip; +1 to that chip's stat; stacks for the fight; pattern 4×2 armor 3 → 2×4 armor 3, HP about 40).

## Rules used for monsters (owner, 2026-12-02 to 12-04)

**Monster token timing**
A monster's tokens land at round start, visible while planning, and overwrite the player's token on that chip. The player can overwrite them at commit. A monster token fires after the player's placements, only if it is still there. GDD §6's boss dispel rule stands as written.

**Monster min**
A monster's min is 1 by default.

**Toxic (monster-only token)**
Lands on a player die and deals damage to the player equal to its pips, once per round. Ignores the player's anti. Erasing the player's token when it lands is intended. Anything can overwrite it. No damage type (owner 2026-12-18).

**Design intent first**
Write what the monster should test, how much HP it should cost a competent player, how many rounds it lasts, and which builds find it easy or hard; derive the numbers from that.

**Heuristics**
The player takes about one factor of the monster's attack per round (armor floors BASE, evasion floors MULT). The player chips about one die value, once or twice. A factor of 1 removes the anti choice; a factor of 2 keeps it, since 1 against 2 is double damage. Keep both factors at 2+ when a round should be a read.

**Upgraded monsters**
An upgraded version (hard list) keeps its family's signature, adds one behavior, and gets its numbers re-tuned (GDD §6, monster families). Monster base armor and evasion: +1 on floor 2, +2 on floor 3, +3 on floor 4.

**Boss HP baseline**
Players reach bosses with mods and can farm more first, so base dice are the wrong baseline for boss HP. Eyeballed for now: a boss has more HP than an elite.

**Sim**
Run the whole cast together once every monster is drafted.

## In the build (floor 1)

| Monster | HP | Lives | Rotation | Role |
|---|---|---|---|---|
| Alligator | 24 | 1 | 1×3 armor 2 → 3×1 armor 2 | renamed Poly Switch (base); numbers to replace, see below |
| Ghost | 20 | 1 | 2×5 armor 1 → 2×2 evasion 4 → 5×2 armor 1 → 2×2 armor 4 | retired from the easy list 12-09; Ghost stays as the elite |
| Alien | 40 | 1 | 1×1 armor 3 → 1×1 evasion 3 | regular |
| Sun | 24 | 1 | 4×2 no anti, repeats | rest fight; teaches race mode (§3.5) |
| Slime | 40 (25 before 12-17) | 2 | 4×3 armor 3 → 1×1 armor 4 → 3×5 evasion 3 → 2×2 evasion 4 → 6×6 no anti | boss |
| Spiral | 40 (24 before 12-17) | 2 | 2×6 armor 4 → 2×4 evasion 4 → 2×4 armor 3 → 2×3 evasion 3 | boss, alternate to Slime |

## Floor 1 lists (owner 2026-12-09)

**Easy list:** Alligator, Alien, Sun (base versions).
**Hard list:** the upgraded versions: Poly Switch, upgraded Alien, upgraded Sun. (Cheap Replica cut 12-18.)
**Base Ghost retires** from the easy list; Ghost stays as the elite.
**Timing:** hard monsters appear after the 5th room of the floor, counting every room (owner 2026-12-09). GDD §6 updated from "the first two fight rooms".

The upgraded versions were drafted with floor 2's +1 base armor in mind; they are floor 1 monsters, so their numbers get checked without it.

**Floor 2 and deeper (owner 2026-12-09):** each floor gets an entirely new batch of monsters. The upgraded versions above belong to floor 1, not floor 2.

## Base versions, suggested changes (not ruled)

**Alligator / Poly Switch base**
Flurry 2×4, Heavy 4×2, replacing 1×3 and 3×1.

**Ghost nerf (moot since base Ghost retired 12-09)**
Flurry 2×4, Heavy 4×2 (an anti of 3 floors it), guarded rounds 2×2 unchanged, HP 20–24.

## Bosses (owner 2026-12-04)

**Slime and Spiral**
Spiral is the alternate boss to Slime, which is why it has two lives; it is not a test. Owner ruling: raise both bosses' HP above the elite's (Ghost, about 48). Patterns unchanged.

Built 2026-12-17 (owner, from overkill in play): **40 per life for both**, i.e. 80 total, above the elite's 48 on the total reading and below it per life. Earlier draft, eyeballed, reading "more than an elite" as per life: Slime 60 per life, Spiral 52 per life. Spiral gets less because its anti of 3–4 every round cuts the player's damage by about a sixth against Slime's rotation. If the owner meant the total over both lives: Slime 30, Spiral 26 per life.

Open: player max HP in the build is 20, and at these numbers a base-dice player likely dies to either boss. Sim before ruling.

## Elite

**Ghost, elite (owner 2026-12-04, name stays Ghost)**
Flickers between ethereal and physical, shown by a token. Ethereal rounds: Ghost places a monster-only Ethereal token on its own ANTI chip at round start; while it is up, evasion 6 and wisp attacks of about 2×3. Physical rounds: no token, no anti, heavy hits (6×2 or 2×6, beyond an average die's floor). Rhythm: physical, ethereal, ethereal, physical. Counterplay: overwriting the Ethereal token at commit pins Ghost physical that round (your hits land, it hits heavy); natural for Anti mark builds. HP about 48; about 16 HP cost per loop when defending well, about two loops. Easy for token builds aiming at its ANTI and for token chip; hard for pure attack builds.

## Upgraded versions (floor 1 hard list)

**Poly Switch (renamed from Alligator; base = polymorphic malware, upgrade idea = metamorphic)**
Teaches that the anti type changes the damage taken. Red always in ANTI, value 3. Green and Blue swap BASE and MULT every round, so the correct anti flips every round. Token: lands on its MULT at round start, colored Green; when Green returns to MULT and matches, Green +1 (permanent). The player can overwrite the token at commit to stop that round's growth, and loses their token at the next round start. Draft numbers: Green 4, Blue 2, HP about 40; three chip rounds, then a spike on round 4 (floor 2, +1 base armor). Red in BASE floors at 2.

**Cheap Replica (CUT 2026-12-18)**
Green always in ANTI (evasion), value 3. Red and Blue swap BASE and MULT. Token on its BASE colored Red; Red +1 on each return to BASE. Draft numbers: Red 4, Blue 2, HP about 40. Red in MULT floors at 2.

**Upgraded Alien**
Guarded 1×1 armor 3 → Guarded 1×1 evasion 3 → Spike 5×3 evasion 3. HP 40, to be re-tuned. The spike round invites penetrating; a failed all-in takes 15.

**Upgraded Sun (owner 2026-12-04)**
Places a Toxic with 2 pips on a random player die at round start, every round. A new Toxic on a die that already has one replaces it, so at most three are up. By hand, with no overwrites: expected Toxics up 1, 1.67, 2.11, 2.41 on rounds 1–4, so 2, 3.3, 4.2, 4.8 damage per round, about 14 over four rounds. Undecided: attack numbers and HP.

**Upgraded Spiral (draft, not ruled)**
+1 MULT per loop. Applies only if bosses get deeper-floor versions.

Owner rejected a growth step for Poly Switch (its token growth replaces it); Ghost became an elite instead of an upgrade.

## Floor 2 test monster (owner 2026-12-30)

Purpose (owner): a monster to test the power of mods as they accumulate, which must also show how well a build holds up defensively. Not a finished floor 2 design.

**Numbers (owner):** HP 45, the elite's 48 cut to 45 as the baseline. Pattern alternates 6×2 armor 3 → 2×6 armor 3. Placeholder name: Moot.

By hand, monster min 1, player 20 HP:
- Uncut it deals 12 a round.
- 6×2 round: Red in ANTI takes 4, 6 or 8 (average 6); Green in ANTI takes 6 on any roll; Blue in ANTI takes 12.
- 2×6 round: Red in ANTI takes 6 on any roll; Green in ANTI takes 10, 8, 6 or 2 (average 6.5); Blue in ANTI takes 12.
- So a correct defence takes about 6 a round, and the player dies in round 4. The build has to deal 45 in three rounds, 15 a round, through armor 3, or bring its own defence.
- Base dice with one die spent on defence deal about 6 a round, so about 18 of 45 before dying.

Name, placement and schedule: the owner called all three moot (12-30). Design's defaults, handed to Code in `docs/inbox/2026.12.30_14.31_GDD.md`: placeholder name Moot; floor 1 hard list for now; no floor 2 schedule.

## Open
- **Hello World (owner note 2026-12-09):** should be the very first monster of the game. Not designed yet.
- Boss HP (sim).
- Upgraded Sun's attack and HP.
- Upgraded Alien's HP.
- Monster token positions: one or three (shared with the mod pricing pin).
- Floors 2–4 rosters (new monsters; GDD §6 families paragraph revised 12-09).

# K Cup Hunters — Game Design Document

> **Title (owner-ruled 2026-08-16):** ***K Cup Hunters*** — three girl silhouettes glowing on the logo; the phonetic wink at a certain K-pop property is the hook ("a title and a logo that gives a chuckle and hooks the player is very rare" — owner). Ruled with Design's objections on the record (see §2 pivot note). Former working name: *Project Drag N Drop* (folder/repo names keep it).
> **Status:** Working draft (v0.1) reconstructed and expanded from the original pitch deck. **§2's fiction is in pivot — see its status note.**
> **Genre:** Single-player mobile roguelite / tactical puzzle combat.
> **Platform:** Mobile (portrait, one-handed), touch-first.
> **Logline (legacy, pre-pivot):** Split space-time into three dimensions and drag-and-drop energy to out-think monsters in a neon-lit war of space pirates.

*All numbers in this document are first-pass proposals for tuning, not final values. They exist to make the systems concrete and testable.*

---

## 1. Vision

### 1.1 One-paragraph pitch
Depth isn't the problem on mobile — *interfaces built for other inputs are.* You can play a deep game on your phone, but the moment it demands precise timing (dodging a Genshin boss) or dense menuing (the buy→equip→compare→test gear loop in an ARPG), you reach for a PC, because touch is bad at exactly those things. Touch is, however, excellent at **direct manipulation** — dragging and dropping. **Drag N Drop** is built so its *deepest* interaction is the gesture touch does *best*: every fight is a small puzzle solved with a single, deliberate drag-and-drop, resolved instantly with loud neon feedback — and the gear loop is held to the same tactile standard (§1.2 pillar 7). You play a privateer in a galactic war, raiding enemy ships and planets, keeping what you can tear loose, and building an ever-stranger arsenal as you go.

### 1.2 Design pillars
1. **Comfortable posture.** The entire game is playable one-handed, thumb-only, in portrait. UI lives in the bottom two-thirds of the screen.
2. **Simple input, deep output.** A round is committed with essentially one touch sequence. That single decision must branch into a wide space of meaningfully different outcomes. **Corollary — the UI is part of the loop, not a layer on it.** Because the deep act *is* the gesture, presentation is not separable from mechanic here: the UI that offloads arithmetic and renders outcomes (§7.4, §9.2) is a *precondition* of the loop, not polish — a turn that forces mental math is a different, worse game. Build and test the loop and its UI as one object; never ask "is the mechanic fun without the UI carrying it," only "does engagement survive *mastery*" (§5.1, §7.6).
3. **High strategy.** Reading the enemy and arranging your dimensions correctly is the skill ceiling. There is always a *best* play and it is rarely obvious.
4. **Instant dopamine.** A correct read pays off immediately and legibly — the screen tells you that you won the exchange before you have to think about it.
5. **Build freedom.** Drops from monsters let players sculpt their own win condition rather than chase one optimal build.
6. **Content via self-scaling difficulty.** Players opt into harder fights to raise reward odds, generating their own endgame content (see §8).
7. **Touch-native all the way down — including the gear loop.** Touch is bad at precise timing and dense menus, great at direct manipulation. Combat already honors this (drag a die, commit). The **build/equip/test/compare loop must be just as tactile and friction-free** — drag a piece of gear in, *instantly* see its effect on your dice, drag it out. This is the part most deep mobile games get wrong (the cumbersome ARPG gear-management loop is exactly why players retreat to PC), and it is currently the project's weakest, least-solved area (§12). If gearing is a menu slog, the whole positioning (§1.3) collapses even if the fights sing. Treat this as load-bearing, not polish.

**Signature mechanic — the swap re-roll.** Rearranging your dice is safe (Rotate); *swapping* a die re-rolls it. Every turn is therefore a push-your-luck choice — settle for the hand you have or gamble to dig for a better one. This is front-and-center to the game's identity and is taught early, not hidden (see §3.2).

### 1.3 Why this works on phone (rationale)
Touch fails at two things deep games lean on: precise/fast targeting and timing (action combat), and dense menus with many small targets (ARPG gear management). It excels at one: direct manipulation — dragging big objects. Most deep mobile games feel bad not because they're deep but because they express that depth through the two things touch is worst at, usually as a port of a mouse/controller design. Drag N Drop expresses its depth through the one thing touch is *best* at, so the interface stops being a tax on the player. The discipline this demands: never add a mechanic that needs twitch timing or tiny tap targets, and hold the gear loop to the same drag-native standard as combat (pillar 7) — otherwise the thesis holds in the fight and breaks in the menus. Precedent that this lane wins when executed: **Marvel Snap** (deep, mobile-first, tap/drag core), with Balatro and Hearthstone as softer evidence.

### 1.4 Structure commitment — what persists (canonical; read before assuming a genre)
*(Added 2026-07-02, resolving a recurring misread: fresh readers — humans and Claude sessions alike — kept parsing this project as a build-reset roguelite, because the doc's vocabulary was roguelite-shaped while the intended structure lived off-doc. This section is the commitment. Every other section cites it; none restates it.)*

This game uses roguelite mechanics as a toolkit, but it is **not a build-reset run game** (the Slay the Spire / Balatro / Hades model, where your build evaporates each run). It is a **persistent-gear extraction-crafter** — nearest loop relatives: Moonlighter / Mystery Dungeon's dive-and-bank, chasing PoE's gear horizon, turn-based. The persistence rules:

1. **Banked gear persists forever.** Equipment in the stash/loadout is never lost. There is no build reset between runs.
2. **A run = one dungeon = one crafting session.** Its product is a single item, visibly constructed across the run's maps (§8). One item per run is the intended reward density — roughly two orders of magnitude below ARPG norms, affordable because the reward is *watching the item assemble*, not a drop lottery.
3. **The stake is the item under construction, not your build.** Die mid-run → the run's product is forfeit; extract or clear → it banks. Banked gear is never at risk. **The bounded-loss law (owner ruling 2026-08-06): death can never take what you owned at dawn — it takes everything the voyage gave you.** The staked base never boards (it's at the forge — that's *why* its slot is empty, §8.1); an upgrade-run death burns the new mods and returns the base unimproved. Loss is always this run's winnings, never your ability to sail again (the anti-gear-fear / anti-hoarding guarantee — without it, nobody would ever stake their best piece and the upgrade-in-place economy §8.3 depends on would die of "too awesome to use"). HP is the run's clock (§7.4).
4. **Session unit = one map (~2–3 min); run unit = one dungeon (~6 maps).** A run is a meal eaten in snacks — interruptible at map boundaries (mid-run save/resume is therefore a build requirement, §12.2.9). *(2026-08-06: "one dungeon" = one floor; descent may chain floors into one run — §8.4. One extracted item per run holds at any depth; a mid-run crafted item is **carried, not banked** — safe at every voluntary exit, forfeit on death, banks only when you leave.)*
5. The §7 campaign is a **deferred onboarding wrapper** — a maybe, not a commitment. The §8 crafting run is the game being built and tested.

Store shelves will still tag this "roguelite," and that's fine — the tag lacks the resolution to express "the build never resets." This section exists so that no designer, document, or future session builds for the wrong genre again.

---

## 2. Core Fantasy & Tone

> **FICTION PIVOT DECLARED (owner rulings, 2026-08-16 — supersedes this section's frame; rewrite queued, Design lane).** The game is fronted by **three hunter characters** — girl silhouettes in neon glow, identity carried by **hairstyle silhouette** (short / long / ponytail — the shape=identity law at logo scale; never portraits, per the §8.6 art-budget rider). This activates the ancestry thread (§8.6 deep-ancestry, reopened 08-07): **the characters ARE the dice-as-characters layer.** "It is no longer a game about dice" (owner) — each hunter **rolls dice for her power** (§3.2's identities are their temperaments: the steady one, the wild one, the lucky one), the three **act by formation** (§3.2's arrangement, the "change your formation to counter your enemy" catchphrase), and **each defends her own way** (§3.3's color-coupling, now characterization — armor is hers, evasion is hers, strip is hers). Mechanically free by the compression note: the systems are untouched, only the nouns re-attach. **Owner ruling on lore: all previously established lore below is disposable wherever it conflicts** — the title+logo hook outranks sunk fiction. What survives naturally: the **§8.4 hunt fiction** (leads, cold trails, brokers, contracts — three hunters working a manhunt needs zero translation; "hunters" fits §8.4 better than "privateers" did) and the **neon-wireframe art identity** (§8.6: "identity, not apology"). **The cast (owner-named 2026-08-16 — names pin closed; each name phonetically encodes her color, fiction-teaches applied to a cast list; hairstyle silhouettes owner-assigned 2026-08-16):**

| Hunter | Color (element) | Silhouette | Temperament (§3.2) | Defense (§3.3) | Theme wing (§8.6.16) |
|---|---|---|---|---|---|
| **Maggie** | magenta (RED) | **long** | the steady one — 2–4, floor-2 rider | **armor** | fire / ignite |
| **Sunny** | yellow (GREEN) | **short** | the wild one — 1–6, sole 5–6 reach | **evasion** | riposte / counter |
| **Cindy** | cyan (BLUE) | **ponytail** | the lucky one — 1–4, Lucky ×1 | **strip** | fortune / Lucky |

The three are the CMY primaries — a deliberate-looking, highly colorblind-separable triad. Internal enums stay RED/GREEN/BLUE (code names; RED already renders magenta). ⚑ Remaining color pin, narrowed: **GREEN's neon shifts lime → yellow to be Sunny's** — a one-value `Swatch` change (Code/UI lane) — pending an on-screen check against **lucky-gold** (yellow glow vs gold Lucky tokens; Cindy owning fortune keeps gold mostly off Sunny's board, but eyeball before ruling). The rendering mockup still gates the characters' on-board form. Aesthetic lineage of the pivot (grim-world/luminous-cast pattern, what we take vs refuse from the gacha grammar, the store-page expectation watch-item): `docs/design-lineage-2026-08-16.md`. Design objections to the title, recorded per house rule: non-fan storefronts read "K cup" + girl silhouettes as a bra joke before the pun; "K-Cup" is Keurig's trademark and unwinnable search; mobile store innuendo policy is a rejection risk on our committed platform. Owner heard all three and ruled — the hook is worth it. *The body below is legacy until rewritten.*

You are a sanctioned pirate — a **privateer** — in a war humanity is losing on paper. Far-future humanity broke from the Great Cosmic Council and declared war on the rest of the galaxy. Catastrophically outnumbered, the human government revived the ancient privateer charter: whatever you strip from the enemy, you keep, legally. The player is one such privateer, and the campaign is their rise from a single salvaged ship to a legend.

**The unifying idea — manipulating space-time *is* how you raid.** This is the spine that ties the mechanic, the fiction, and the art budget into one thing. A privateer doesn't shoot it out broadside-to-broadside; they **tear open space-time, pour raiders through the portal onto the enemy ship, and pull back before the counter-boarding lands.** "Splitting space-time across three dimensions" (§3) is not a sci-fi gimmick bolted onto piracy — it is the *act of raiding itself*. The combat verbs and the fantasy are the same gesture.

This makes the combat stats read **diegetically**, not abstractly:

| Stat | In the fiction |
|------|----------------|
| **BASE** (위력) | how hard each boarding strike hits |
| **MULT** (반복) | how many raiders / waves you push through the portal |
| **ANTI** (수비) | how you brace for their counter-boarding — *armor* (reinforce the hull), *evasion* (phase out through the portal), *strip* (sabotage their defenses before they fire) |
| **Dice colors** | flavors of portal / raid energy |

**Production payoff — one animation, used everywhere.** Because combat is symmetric (both sides use base/mult/anti, §3.4), the **same portal-and-raid animation serves the player's attack and — mirrored and recolored — the monster's attack.** A single VFX rig covers both sides *and* sells the entire space-time theme. The cheap route and the cohesive route are the same route.

**Tone:** Defiant underdog, heist-and-raid energy, high-contrast neon noir. Loud, confident, a little reckless.

**Art direction:** Lean hard into neon and emissive effects. Neon glow is cheap to produce and reads as premium, so the world, UI, enemies, and VFX are all built to exploit it — dark backdrops, saturated rim light, bloom, and color-coded energy. The combat colors (RED / GREEN / BLUE) are the visual backbone and must stay readable at a glance (see §3.3 and §10). **Beat repetition, not the budget:** the raid animation is one rig, but its *reading* varies by outcome — a big BASE hit is a bright, violent surge; a high MULT is a rapid flurry of small portals; a clean evasion is a phase-out shimmer. This masks the recycled animation in the short, frequently-watched fights *and* doubles as combat feedback (§10.2) — the same work serves both.

---

## 3. Core Combat System

### 3.1 The three dimensions
When the player "splits space-time," the released energy is distributed across three dimensions. Each dimension governs one combat stat:

| Dimension | Korean | Governs | Player-facing meaning |
|-----------|--------|---------|------------------------|
| **Power** | 위력 | How much damage one hit deals | "How hard" |
| **Repeat** | 반복 | How many times that hit lands | "How many" |
| **Defense** | 수비 | How you respond to the enemy's counter | "How safe" |

The fundamental damage identity for one combat round is:

```
Damage dealt = Power × Repeat
```

Splitting energy is the entire decision. Pour everything into Power and a single hard hit can be blunted; spread into Repeat and you chip reliably; bank into Defense and you survive a turn you'd otherwise lose. The tension is that energy is finite and the enemy's defense will eat part of whatever you build.

### 3.2 The dice, the slots, and the two verbs (canonical — see build-status note below)
The player has exactly **three dice**. Each die has:
- a **fixed color** — one RED, one GREEN, one BLUE (the WHITE element exists in the enum but is currently unused by the player; see §3.7);
- a **value re-rolled fresh every round** — its range and temperament are the die's identity (below; historically all three were 1–6).

**Dice identities (owner's defaults 2026-08-15 — first-pass per the balance-later convention; supersedes uniform d6):** each die owns a value distribution — character that survives the reroll:

- **RED — the steady one: rolls 2–4.** Never a dead roll, lowest ceiling. **Reduction-floor rider:** a factor fed by RED floors at **2**, not 1, against all reduction (enemy anti, future suppression tokens) — its minimum is its minimum: it can only be reduced to what it could roll. Consequence: seating RED where the enemy's anti aims blunts their cut — a *defensive* formation read.
- **GREEN — the wild one: rolls 1–6.** The only die that reaches 5–6, and the only one that can roll a dead 1 (16.7%) — race turns and mult-risk live here *by choice* (per §7.8, mult=1 becomes an elected gamble instead of an ambient tax).
- **BLUE — the lucky one: rolls 1–4 with innate Lucky ×1.** Skewed high (its 4 lands 44%), near-immune to dead rolls (1 = 6.25%); mean 3.13 vs RED 3.0, GREEN 3.5.

**Lucky ×N (canonical semantics, owner 2026-08-15):** roll N+1 times, keep the highest. Lucky stacks in **trials** — frequency stacking under §8.5's stacking law, never magnitude: each copy adds one roll, returns diminish, and no stack exceeds the die's ceiling (the probabilistic twin of §5.3's floor-capped defense — self-balancing by construction). Innate, mod, and token Lucky sum their ×N. Value is intent-split, not die-ranked: ceiling-chasing Lucky is GREEN-premium (only reach to 5–6); floor-fixing Lucky is near die-agnostic (the d4's fatter 1-chance means BLUE's innate does near-maximal rescue work).

*Identity watch-pins (sim before ship, §7.8):* the damage ceiling drops 36→24 (GREEN 6 × best-other 4) — **every HP/kill-window tuning table rebases; epoch event**; formation-entropy stat (how often optimal seating deviates from a default — the seat-ossification tripwire: a die's specialty must lose to a bad roll and to a defense need; §6.2's "situational, never dominant" applied to your own dice); §7.10 kill-threshold distributions re-derived per die; the swap-gamble preview must fold **the picked-up die's own distribution** (a 1–6 fold on BLUE would lie — §3.4); Max token's "max" is die-relative (4 on RED/BLUE, 6 on GREEN — catalog #2 pricing note). *§3.6's worked example predates the identities (RED can no longer roll 5) — numbers pending re-derivation.*

There are **three action slots** — **BASE** (damage per hit), **MULT** (number of hits), **ANTI** (defense). Each round, every die sits in one slot, and the die's *value* feeds that slot. The whole game is deciding which value goes where, using two verbs:

- **Rotate** — shifts the whole dice row one column step (left or right); the action slots stay fixed. This is how you choose which of your three values becomes damage, hit-count, or defense. Rotate is the *safe* verb: it rearranges what you already have, nothing re-rolls.
- **Swap — exchanges two dice's positions AND re-rolls the die you picked up.** This is a signature mechanic, not a side effect: swap is the *risky* verb. It is the player's only tool to **dig** for a better roll — trade a known value you don't like for a fresh random one, at the cost of disturbing your arrangement. The push-your-luck of "settle for this turn or gamble for a better one" is a core source of tension and must be taught and surfaced explicitly in the UI (e.g., show that a swap will re-roll, and which die). Never let it read as a hidden or accidental behavior.

**State model (precise).** The board is two rows over three **columns** (positions 0–2):

- **Action row** — the labels **BASE / MULT / ANTI**, one per column, each used exactly once. **Fixed furniture: slot order never changes at runtime** (BASE left, MULT middle, ANTI right — position is meaning; canonical statement in `docs/ui-spec.md` §4–5).
- **Dice row** — the three dice, one per column. Each die has a **fixed color** (RED / GREEN / BLUE) and a **value** re-rolled at the start of every round (ranges per the identities above). Dice are the only things that move.

A column's action reads the value of the die sharing that column. So each round resolves to:

- `BASE`  = value of the die in the BASE column
- `MULT`  = value of the die in the MULT column
- `ANTI`  = value of the die in the ANTI column
- `anti_type` (defense **mode**) = **color of the die in the ANTI column**

Both verbs move dice; the slots never move:

- **Rotate (safe)** — shifts the **whole dice row** one column step left or right (cyclic — the end die wraps around). Nothing re-rolls. Use it to re-pair your existing values/colors with BASE/MULT/ANTI.
- **Swap (risky)** — exchanges **two** dice between columns **and re-rolls the die you picked up**. Use it to put a different color/value in a slot and gamble a fresh roll.

(Both arrangements were historically expressed as "rotate the labels, dice stay" — mechanically identical pairings. The dice-move framing is canonical since the 06-11 UI remake: it preserves position-as-meaning and the monster-mirror alignment. See ui-spec §5.)

> **Build status (2026-06-12):** the current Godot build is the **legacy version** — `rotate.gd` still rotates the action labels over stationary dice (pairing-identical outcomes, opposite visual). The canonical dice-move model ships with the ui-spec §8 tray rebuild (Code Claude work order). Until then, this section describes the design, not the running build.

Consequence: there are **two ways to change your defense mode** — *rotate* a different-colored die into the ANTI column (no re-roll), or *swap* one in (re-rolls). The defense mode is always just "whichever die currently sits in the ANTI column."

Each turn you commit **at most one verb** (a swap or rotate — or none, just confirming the current hand): moves are *staged* — shown with live preview, revertible — and the round resolves on Confirm (ui-spec §5). This is the "drag and drop": you drag values into the right shape, then commit.

### 3.3 The anti-slot color decides your defense mode
This is the keystone rule. Your **defense type is the color of whichever die currently sits in the ANTI slot**:

| Die color in ANTI slot | Reduces the enemy's… | Defense mode | Best against |
|---|---|---|---|
| 🔴 **RED** | BASE (damage per hit) | **Armor** | Many small hits (low base, high mult) |
| 🟢 **GREEN** | MULT (number of hits) | **Evasion** | Few big hits (high base, low mult) |
| 🔵 **BLUE** | ANTI (their defense) | **Strip / setup** | Tanky enemies; enables your own all-in |

Because reducing MULT removes `anti × base` damage while reducing BASE removes `anti × mult`, armor wins against high-mult attackers and evasion wins against high-base attackers — the math backs the intuition. BLUE is the offensive defense: spending your anti to cut the enemy's anti means they mitigate *your* attack less the same turn, which is the bridge to a one-shot.

### 3.4 Damage resolution (deterministic, symmetric in structure)
Both sides hold the same four numbers: `[base, mult, anti, anti_type]`, and resolution is symmetric **in structure** — with one deliberate carve-out: **strip (anti_type = ANTI) is player-only; monsters defend via armor or evasion but never strip (§6.1).** Resolution each round:

1. **Player's anti reduces the monster's roll** at the index its color points to (BASE/MULT/ANTI), floored at a minimum of 1 (you can never fully zero a factor).
2. **Monster's anti reduces the player's roll** the same way, using the monster's own anti and anti_type.
3. **Both attacks resolve as `base × mult`** against the reduced rolls. Each surviving hit lands as a chunk; hits lost to a MULT reduction display as **MISS** pops, value lost to a BASE reduction displays as **BLOCKED**.

There is **no randomness in resolution** — the only RNG is the dice you roll at the start of the round. Given a roll and a visible monster pattern, the outcome of any arrangement is fully computable.

**Which factor to reduce (the floor matters).** When your anti cuts one of the enemy's factors, the damage you remove is:

> `removed = min(anti, factor − 1) × other_factor`

— the cut you can *actually* make, times the factor you didn't touch. The `factor − 1` is the min-floor (no factor drops below 1), so a large anti is **wasted** against an already-small factor. This produces two regimes, and the optimal target flips between them:

- **Anti large enough to floor a factor → reduce the *bigger* factor.** e.g. enemy `2 × 5`, anti 4: cut the 5 → `2 × 1`, removing **8**; cutting the 2 only removes 5 (three anti wasted on the floor).
- **Anti too small to floor → reduce the factor with the *bigger partner*** (usually the smaller factor). e.g. enemy `3 × 4`, anti 2: cut the 3 → `1 × 4`, removing **8**; cutting the 4 removes only 6.

Consequence: the best color to land in your ANTI slot depends on the enemy's *current roll* and *your anti value* — a per-turn read off visible numbers, not a fixed archetype lookup. This is emergent depth (discovered in play, not scripted). The live-outcome preview (§9.2) should surface it so players *feel* the floor-math rather than having to compute it.

### 3.5 The central tension (the knot)
Three random values, three colored dice, three slots — and they all compete. Your biggest value wants to be BASE (damage); but you also need a value on MULT (or your damage is multiplied by a small number); and the die you spend on ANTI determines *both* your defense value *and*, by its color, your defense mode. You cannot, for example, put RED's value into BASE **and** use RED to make your defense Armor — it is one die. Choosing your defense mode therefore costs you a specific colored value elsewhere. This coupling is the **core** of the design — most content is wrapped around it. (It isn't *every* turn, though: the monster's anti can switch the round into other decision modes — strip-or-survive, or a pure race — see §6.2.)

### 3.6 Worked example (real model)
Monster pattern this round: `base 5, mult 2, anti 1, anti_type = BASE` (HP 12). You can see all of it.
Your roll: **RED = 5, GREEN = 4, BLUE = 1.**

- **Safe line (evasion):** rotate so GREEN(4) sits in ANTI → anti_type GREEN cuts the monster's MULT from 2→1. Put RED(5) in BASE, BLUE(1) in MULT. You deal `5 × 1 = 5` (monster's anti 1 cuts your BASE to 4 → `4 × 1 = 4`), monster to 8. Their counter is now only one hit of 5 → you take 5. You survive comfortably but the fight is slow.
- **All-in line (strip):** rotate so BLUE(1) sits in ANTI → cuts the monster's anti from 1→0, so your hit lands full. Put RED(5) in BASE, GREEN(4) in MULT → `5 × 4 = 20 ≥ 12` → **kill before the counter.** The right read here is aggression — and notice it was only possible because this roll handed you a high BASE *and* a high MULT at once. On a worse roll you'd take the safe line, or **swap** to gamble for a better one.

### 3.7 The WHITE element / open mechanic
WHITE exists in the element enum and color tables but has no combat role in the current build (the player's three dice are RED/GREEN/BLUE; `anti_type` only meaningfully targets BASE/MULT/ANTI). It is a free design slot: candidates include a wild die that can act as any color, a fourth "anti_type" that does something novel, or a resource for a meta-mechanic. **Decide its purpose or cut it** — leaving it half-defined invites confusion.

---

## 4. Player Progression Systems

### 4.1 Health, energy, and run state
A **run** is one dungeon — a single crafting excursion (§1.4, §8). *(Rewritten 2026-07-02; previously "a single campaign attempt through the act/dungeon structure," which was the roguelite framing §1.4 retires.)* The player carries:
- **HP** — the run's clock: persists across the run's maps *and floors* with scarce healing inside (§7.4), **refunded in full only at each new run** (owner ruling 2026-08-06). **Defeating a floor's boss recovers roughly half of max HP** (first-pass number, epoch-2 placeholder) — so depth is limited by within-floor attrition net of boss refunds: descent stays a decaying sequence whenever a floor costs more than the refund, which is the intended pacing lever. Hitting 0 ends the run and forfeits the voyage's winnings (§1.4 bounded-loss law); everything owned at dawn is untouched.
- **Energy pool / dice count** — the size and quality of the hand drawn each round; grows with gear.
- **Equipment loadout** — banked items installed in equipment slots (§4.2); persistent, never at risk (§1.4).
- **Relics / passives** — effects collected mid-run from events and bosses (§4.3). *Scoping under the new structure — run-scoped (evaporate at extraction) vs. banked like gear — is an open call (§12.2).*

### 4.2 Equipment & slots
*(Acquisition superseded 2026-08-05/06: gear is made by the §8 crafting run — vessel → ceremony — not awarded from reward pools; the act-based slot expansion below is campaign-era framing, deferred with §7. Slot count as-built: four, one molten per voyage, §8.1.)*
- **The bootstrap (owner ruling 2026-08-06): the player never has zero gear.** A fresh account starts with **basic equipment in every slot — deliberately outgrown within the first few runs.** Starter pieces are real gear (stakeable, sellable, legal everywhere) with humble numbers; the first voyages are about replacing them, which makes the early game teach the loop by playing it (see §8.4 introduction schedule).
- The player has a limited number of **equipment slots**. Builds are defined by which equipment occupies those slots.
- **Slots expand at Acts 2, 4, and 6:** completing a dungeon in those acts grants an **additional equipment slot**, widening the build over the run. *(Campaign-era, deferred.)*

Equipment categories (proposed):
- **Dice modifiers** — change the hand: more dice, higher-value dice, recurring colors.
- **Track modifiers** — change how a dimension behaves: position-based bonuses, conversion (excess Power → Repeat), caps raised.
- **Defense tech** — new color behaviors, dual-color dice, retained defense across rounds.
- **Triggered effects** — on-kill, on-overkill, on-first-die, on-perfect-read payoffs that reward precise play.

### 4.3 Relics / passives
Smaller run-long modifiers found via events and elite/boss kills. Unlike equipment, relics don't take slots; they tilt the math (e.g., "+1 to the first Magenta die placed each round," "overkill damage carries to the next monster"). Relics are the texture that makes two runs of the same act feel different.

### 4.4 Meta-progression (cross-run) — guild standing (drafted 2026-08-06; build-deferred until the dungeon lands)
The soft currency is **standing with the guild/broker — favors owed** (refines the old salvage/"prize" placeholder). **Every completed contract pays standing regardless of outcome** — juiced contracts and depth pay more, even a forced extraction pays (the guild values survivors). This is the anti-dud drip: a run's material loss is capped at ~20 minutes by design, but the peak-end moment can still ship a disappointment — standing makes every run deposit *something*, and specifically it funds the **token economy** (§8.3/§8.4: bans, rerolls, re-pair, dock rerolls — the control instruments had no income side until now). The loop: *fate wrongs you → you accumulate leverage against fate* — dud marriages literally fund the anti-dud instruments (the KeyForge valve, self-funding; `docs/design-lineage-2026-08-06.md` §2).

**Spends:** ceremony/dock tokens · dossier upgrades · **commissions** (below) · cosmetics (neon palettes). **Two laws:** (1) **favors buy percentile and access, never power** (§4.4's horizontal lean, enforced — the marriage RNG stays the last wall, protected by token *pricing*); (2) **income scales with ambition, not volume** — pay per contract outcome, never per minute (no shallow-run farming).

**Standing thresholds ARE the introduction schedule's mechanism** (§8.4): broker services (blood prices, tier rooms, cleansing, mod-buying) unlock at reputation rungs, diegetically — "the broker doesn't offer blood-prices to strangers." One currency, three jobs: consolation drip, token income, content pacing.

**Commissioned gear (owner rulings 2026-08-06).** Standing buys a **one-stat item — one specific chosen mod, nothing else** (this is §8.3's *partial gear*, commissioned instead of drafted — no new object type). It anchors the **authorship–power law**: full authorship exists only at the floor of power — every rung upward surrenders authorship to fate, and the marriage stays the only road to strong gear. Guards: non-keystone stats are **tier-capped below a mediocre draft** (a floor, never a rival); legendary-class never enters the shop; the bought item is a **legal stake** (no biography at purchase — meaning arrives through the forge; the shop's blandest object is the upgrade-in-place on-ramp). **Keystone-grade IS purchasable** (owner ruling — being luck-locked out of an *archetype* is the genuinely horrible state; keystones are behaviors, not stats) **with a mandatory price-tag curse** (first-pass: 20% less damage — placeholder per the balance-later convention). This is §8.5's curse-species-1 at its cleanest: elected at a literal till, the drawback is the balance budget. Refined law: **commissions sell function, never net power.** The curse **rides the bought bead, not the item** — replace the guild's shoddy loaner with a forged keystone bead and both lift together (species-1 compliant: the whole power was swapped, the price-tag never erased alone). The redemption arc is the chase: rent the archetype, play it cursed, forge the real thing.

**The ceiling doctrine (owner-directed 2026-08-06 — pity, done in our grammar).** Players hate unbounded tries-for-X; every chase needs a visible ceiling. But the ceiling goes on **access, never on outcome**: pity that guarantees *seeing* the thing is loved (MH's craftable paths — lineage doc §4); pity that guarantees *owning the perfect version* deletes the chase (§8.3: perfection stays asymptotic). Our two deterministic paths: (1) **the preset tree is the standing buffer** — any discovered node is always re-acquirable by plan (§8.5 discovery-gating; this was designed as the "can't find the mod for too long" buffer from day one); (2) **commissions** — spend standing to guarantee a mod *type* appears in the next voyage's offer pool ("the guild sources it"): deterministic access, but it still walks through the vessel and the ceremony like everything else. Ceiling on finding, never on the marriage.

---

## 5. The Build Game (deep dive)

The promise of pillar 5 ("build freedom") is that monster drops let players sculpt a personal win condition. With a base loop of only 3 dice and 3 slots, **the build layer is what grows the decision space** (see the §5.1 caveat) — equipment changes the dice, the values, the slots, or the resolution rules. Build identities form around which factor the player wants to break:

- **BASE-spike builds** — push for one enormous hit; rely on BLUE-strip so the hit lands full. Need gear that raises base or guarantees a high die.
- **MULT / volley builds** — many small hits; want gear that raises mult floors or adds dice; punished by RED-armor enemies.
- **ANTI / attrition builds** — win exchanges turn after turn; gear that retains anti or boosts its value; convert safe turns into BLUE setups.
- **Reroll / dig builds** — lean into swap's re-roll: gear that makes rerolling cheaper, safer, or stackable so you can sculpt the perfect roll.
- **Color-fixing builds** — gear that lets a die change color or adds a WHITE/wild die, breaking the §3.5 coupling so you can pick value *and* defense mode freely.

A healthy meta has no single dominant build because each is hard-countered by a recognizable enemy archetype (§6.2), so the player is rewarded for tailoring within their identity rather than autopiloting.

### 5.1 The base-loop caveat (most important balance risk)
With three dice and three slots, the arrangement space is small enough that an experienced player solves the optimal turn almost instantly. **Until equipment expands the loop, fights risk feeling mechanical.** Two levers protect the early game: (1) make the swap-reroll gamble matter (genuine dig-or-settle tension every round), and (2) introduce build pieces early and often so the rule-space — not just the numbers — keeps growing. Prototype the un-geared loop honestly before assuming the gear will save it.

### 5.2 Gear customization surface — decision checklist
Before designing the gear *UI* (pillar 7), decide what gear is allowed to *change*. Every item below is a real hook point in the current system. **Triage each Want / Maybe / Cut**, ⭐ the 2–4 that should define a build's identity, and be stingy — a smaller surface is easier to make tactile and to balance. ⚠️ = touches a core invariant or pillar.

**A. The dice themselves**
- Add a 4th die (and a 4th slot?) — biggest expansion of the decision space (§5.1).
- Raise a die's value range (e.g. 2–7) or flat +N to a die.
- Weighted / loaded dice (biased toward high or specific values).
- Add a WHITE / wild die — resolves the open WHITE question (§3.7); acts as any color.
- Let a die change color — ⚠️ partially breaks the §3.5 coupling (the core knot).
- Dual-color die — ⚠️ same caution.
- A die that does NOT reroll on swap — ⚠️ softens the signature swap gamble.

**B. The slots / actions**
- Add a slot / a 4th action type (beyond BASE/MULT/ANTI).
- A slot with a passive bonus ("BASE slot always +1").
- Position-based bonuses (leftmost/rightmost slot does extra) — gives ordering meaning.

**C. The mapping & coupling rules** ⚠️ *(the heart of the game)*
- Set anti_type independently of the anti-slot die's color — ⚠️ removes the central tension; reserve for a marquee build-defining piece only.
- A second ANTI (defend two factors at once).
- Convert overflow (excess BASE spills into MULT).

**D. The verbs (rotate / swap / reroll)**
- Extra action per turn — the "hold/pass" power-up (§7.4 / §3.2).
- A free swap that doesn't reroll (pure reposition).
- Extra / cheaper / safer reroll (e.g. keep the higher of old/new).
- Choose-the-value reroll — ⚠️ erodes push-your-luck.
- Rotate also does X (e.g. buffs the die landing in BASE).

**E. Resolution math & triggers**
- `base × mult` modifiers (+N base, ×2 if mult is 1, +N if all-same-color…).
- On-kill effects (overkill carries to next monster, heal, salvage).
- On-block / on-miss / on-evade effects (reward correct defense reads).
- First-hit / last-hit bonuses (ordering & combo builds).
- Change the min-floors (defined canonically in §6.1) — ⚠️ letting a factor hit 0 enables full lockouts.

**F. Defense (anti) behavior**
- New anti modes beyond armor/evasion/strip.
- Anti that also deals damage (thorns / counter).
- Anti carryover (unused mitigation persists) — ⚠️ changes attrition math (§7.4).
- Lifesteal / heal-on-hit — ⚠️ fights the scarce-healing economy; rare & costed only.

**G. Information / lookahead**
- See 2 patterns ahead (vs. default 1, §6.1) — ⚠️ info overload risk on phone.
- Reveal an enemy weakness / exact stats early.
- Preview the value a reroll will land on — ⚠️ removes the gamble.

**H. Survivability / HP / run**
- Max HP increases.
- Heal at floor transitions (vs. only between dungeons) — ⚠️ loosens attrition tension (§7.4).
- Extra equipment slots beyond the Acts 2/4/6 baseline.
- Damage cap / one-time shield (anti-spike insurance).

**I. Meta / economy**
- Salvage gain, shop prices, reroll-the-shop.
- Legendary / drop odds (ties into §7.5 risk events).
- Relic synergy hooks (gear that buffs other gear / a color / a build tag).

### 5.3 Measured relic power (sim — `tools/balance_sim.py`)
Concrete data on how hard different relic archetypes swing the math, so rarity/tiering can be set deliberately. All vs. the **post-breather** gauntlet, un-geared baseline **76% win / 53% "one-more-round" tension**, optimal-ish 1-ply AI. (§7.7 measured the *pre-breather* gauntlet, baseline 66% — don't mix the tables; see §7.8 on the +11pt breather swing.)
> ✅ **Verified (2026-06-12):** the relic variants were re-implemented in `tools/balance_sim.py` (sha `ec45109c…`) and the run committed to `docs/sim-results/2026-06-12-relic-sweep.md` (N=3000, seed=1). The directional table held — every `+N` row within ~1pt — with **one correction (relic A, see lessons)**. Numbers below are the verified sweep values. Two metrics: **win%** and **lethal-margin%** (of wins, the boss's next hit ≥ your finishing HP — the "barely survived" feel). Sweep baseline 74% (N=3000) vs the 76% summary figure above is within MC/seed variance.

| Relic | win% (`+1 / +2 / +3`) | tension — lethal-margin% | character |
|---|---|---|---|
| *baseline (no relic)* | 74 | 52 | — |
| **B — re-roll your lowest die** each round | 91 | 49 | variance-cut; holds tension |
| **A — keep your highest die** (reroll the other two) | 92 | 49 | variance-cut; holds tension; **consistently ~1.3pt > B (sign-stable across seeds), a small real edge — not the +19pt standout once guessed** |
| A + B together | 97 | 46 | a near win-button |
| **+N to ANTI only** | 83 / 87 / 89 | 52 / 50 / 50 | **weakest; self-caps ≈89%; tension fully held** |
| **+N to BASE only** | 90 / 97 / 99 | 46 / 35 / 29 | strong; tension *erodes* as it scales |
| **+N to ALL stats** (uncapped) | 98 / 100 / 100 | 38 / 17 / 3 | solves it; tension *gutted* |
| *(reference) one-time last-stand shield (§7.7)* | 88 | 59 ↑ | the gold standard: win **and** tension up |

**Lessons to bank:**
- **The real tension-killer is ending fights *fast and full*, i.e. *offense* — not defense (this is counter-intuitive).** Pure offense (`+N base`) makes you kill quicker → take less cumulative damage → finish with a fat buffer → tension erodes (53→30 as it scales). Pure defense (`+N anti`) can't do that, because **the anti floor (factor → min 1, never 0) means defense can never fully negate a hit** — you survive *more* but always *barely*, so tension holds at ~51% even at +3.
- **Floor-capped defense is self-balancing — the safest relic stat.** `+N anti` plateaus around **88% no matter how high you push it** (extra anti is wasted once it floors a factor), and it preserves the knife-edge. Great for common/mid relics; it physically can't trivialize the game.
- **Offense (`+N base`) is the spicy one** — stronger (→99%) but it eats tension as it scales. **`+N` to ALL stats is the trap** — strongest and most tension-destroying, because `(base+N)×(mult+N)` is *multiplicative* offense that ends fights instantly. Even **+1-to-all nearly solves the un-geared game (98%)** and halves tension. Flat global `+N` should be capstone-rare at most; `+2`/`+3` shouldn't exist without monster scaling.
- **The dice-quality relics (A, B) raise win% ~+17/+16pts while keeping tension (~48–49%).** A = keep your highest die and reroll the other two; B = reroll your single lowest. A *flattens the swap-reroll gamble* (best die locked); B keeps the randomness alive. **A is consistently the stronger of the two — but only just:** a 6-seed *paired* sweep (`docs/sim-results/2026-06-12-relic-AB-seedsweep.md`) puts A ahead by **+1.32pt ± 0.24, sign never flips** — a real, sign-stable edge (the gap looked like noise only because absolute win% swings more than the paired difference does). It is *not* a +19pt standout, and not a tie. Pricing call (Design, **decided 2026-06-12 — thread closed**): priced as a **near-pair**, A ≥ B (1.3pt is sub-perceptual; A locks your best die, B keeps variance alive). The sticky/ratcheting-best-die buff for A was **considered and declined** — a small real edge is acceptable flavor.
- **The 6-cap barely matters (verified).** Clamping dice at 6 changed `+2 base`'s win% by 0.7 point — the power is in *raising the floor* (removing low dice), not exceeding 6. So the cap rule is **not** a balance lever; **rarity is.**
- **Rarity guide:** floor-capped-defense relics = safe (common-OK); A/B and `+N base` = high rarity; `+N`-to-all and last-stand-class = capstone/boss-drop.
- *Caveats:* 1-ply AI; relics modelled as always-on; numbers vs. the current (breather) gauntlet.

**Decisions to lock before UI work:**
1. Which 2–4 surfaces define build identity (the ⭐ items)? Everything else is supporting texture.
2. How many of these are live at the *base* loop vs. unlocked only by gear (§5.1)?
3. **Data shape:** can every Want item be expressed as data on an equipment resource (like `Pattern` is) so designers add gear without code? This gates how fast the gear loop can iterate.
4. The hard "don'ts": which invariants are off-limits to gear entirely (e.g. never fully break the color coupling at common rarity; never let an anti floor reach 0 cheaply)?

---

## 6. Enemies & Encounters

### 6.1 Enemy stat model (as built)
A monster is a `Pattern` resource: `[base, mult, anti, anti_type]`, plus HP. Each monster holds a `pattern_list` and steps through it **cyclically** (`current_round % size`), setting its roll at the start of every round. That round's roll is **fully visible to the player** during planning — this is not a per-turn telegraph you might misread, it is complete information, and because the pattern repeats, a player who has seen the monster once knows the entire upcoming sequence. Skill is *planning against a known script under a random hand*, not reading a hidden intent.

Design implication: difficulty comes from **pattern shape and timing** (e.g., a big BASE spike every 3rd round you must prepare evasion for) and from **how well your roll can answer it**, not from surprise.

**A monster is a rotation, not a stat-block.** Its identity is the *sequence* of shapes in its `pattern_list`, not any single round's numbers. This matters because of a staleness trap: if a monster's shape never changes (e.g. always low mult), the **read** — "which factor do I counter?" — is solved on turn 1 and the defense color is the same forever (the awkward "GREEN every turn" problem). The knot survives (can you *afford* that color this roll?), but the *read-the-enemy* feeling flatlines. Fix: an interesting monster **rotates which factor it threatens** round to round — base this turn, mult next, a spike on the third — so you must re-read every round, and the one-step lookahead / conveyor planning (below) actually earns its keep (both are pointless against a monster that does the same thing every round). A *static* pattern isn't banned — it's a deliberate **rest fight** (§7.4) where defense is autopilot and only your offense allocation varies with the roll. Rule of thumb: a harder or more interesting monster has a **more demanding rotation**, not bigger fixed numbers.

**One-step lookahead.** The player also sees the monster's **next** pattern, not just the current one. This is what gives the forced single action (§3.2) a second job: your one move each turn should both resolve this round *and* migrate your persistent color/slot layout toward what's coming — turning "forced to act every turn" from a punishment into rolling, conveyor-style planning. Show the next pattern as *what it demands* (a glanceable "incoming: you'll want **evasion**" hint — mode word + icon, never a color name, per ui-spec §6), not raw numbers, so players plan by recognition rather than re-analyzing four stats every turn. (The hint's final visual form is being settled soon — ui-spec open item 8; icon chip is the working default.) Show only **one** step ahead — more floods a portrait screen and kills the snap-decision feel.

**Monsters defend only — strip is a player-only mode.** A monster's `anti_type` is always **BASE (armor)** or **MULT (evasion)**, never **ANTI (strip)**. Monsters reduce your damage or your hit-count; they never strip your anti. Two reasons: it keeps **anti-vs-anti** ordering weirdness out of resolution (`anti_operator()` applies the player's reduction before the monster's, so a mutual strip would be order-dependent and unintuitive), and it makes tearing open the enemy's guard part of the *player's* identity. Min-floors are `[1,1,0,0]` on both sides; the player's anti-floor of 0 is now just defensive cleanliness, since nothing ever strips the player. (One player-side rider: a RED-fed factor floors at 2 — §3.2 dice identities.)

### 6.2 Threat shapes (the vocabulary of rotations)
A monster's rotation (§6.1) is built from per-round **threat shapes**. These describe what a *single round* demands — a monster cycles through several of them; it is **not** "a Brute" for the whole fight. Use them as building blocks for sequences, not as labels stamped on whole monsters.

**The defense math (why the color isn't fixed).** This is the §3.4 floor formula (`removed = min(anti, factor−1) × other_factor`) read from the *defense* side — your ANTI color picks which enemy factor you cut:
- **RED / armor** cuts enemy base → saves `min(anti, base−1) × mult`
- **GREEN / evasion** cuts enemy mult → saves `base × min(anti, mult−1)`

Pick whichever is larger. The two have *different caps* (the §3.4 floor, specialized): armor is capped by the enemy's **base** (can't shave a hit below 1) and scales with mult; evasion is capped by the enemy's **mult** (can't remove below 1 hit) and scales with base. So the best color depends on **your anti magnitude**, with a crossover:
- **Low anti** (below both caps): cut the *bigger* factor → Heavy (big base) wants GREEN, Flurry (big mult) wants RED.
- **High anti** (past the caps): armor → `(base−1)×mult`, evasion → `base×(mult−1)`; armor wins iff **base > mult** — so it **inverts**: Heavy wants RED, Flurry wants GREEN.

*Example, enemy base 5 / mult 2:* anti 2 → armor saves 4, evasion saves 5 → **GREEN**; anti 4 → armor saves 8, evasion saves 5 → **RED**. Same enemy, opposite answer, decided by your roll.

| Round shape | What it threatens | Your response |
|---|---|---|
| **Heavy** (high base, low mult) | one big hit | small anti → GREEN (negate the hit); large anti → RED (chip the fat base across both hits) |
| **Flurry** (low base, high mult) | many small hits | small anti → RED (flat cut × every hit); large anti → GREEN (evasion deletes many hits; armor is capped by the tiny base) |
| **Guarded** (high anti) | mitigates *your* attack | BLUE to strip, or just out-scale it — this is an **offense** problem, not a defense one |
| **Spike** (a burst round in the cycle) | a sudden lethal jump | pre-position the round *before* it lands, via lookahead (§6.1) |
| **Fragile** (high output, low HP) | a race | ignore defense; BLUE-strip all-in on a strong roll |

For **both** Heavy and Flurry the correct color is *conditional on your current anti value*, not fixed — and it literally inverts at high anti. That conditionality is the feature: it keeps "read the enemy" a live decision instead of a memorized lookup, and it's exactly what a static monster (§6.1) loses. It also means the defense read stays alive even against a *constant* monster, because the best color flips with whatever anti die your roll hands you. A good rotation then strings these shapes so the player's right answer keeps moving on top of that.

**Decision modes — a monster's anti is secretly a mode-selector.** Beyond *which* color, the monster's anti value chooses *which sub-game* the player plays this fight:

- **anti meaningful → the trilemma** (§3.5): your one ANTI die can mitigate base (RED), mitigate hits (GREEN), **or** strip (BLUE) — never more than one.
- **anti high → strip-or-survive**: BLUE to land your hit clean, or defend and chip slowly (the **Guarded** round).
- **anti 0 → race mode**: strip is dead and mitigation is moot against a corpse, so the puzzle collapses to "stack your two best on RED/GREEN and gamble a reroll to reach lethal." Still a real decision — *can you close this turn? whiff and you eat the counter undefended* — just a different muscle than the color read (the **Fragile** / Alien role).

Mode-variation is an asset, not a leak: it gives the game texture and rests the "which color" muscle while working the "optimize and gamble" one (§7.4). **Corollary authoring rule: a monster needs anti for the player's BLUE/strip to mean anything** — race monsters correctly have none. Three guardrails keep modes healthy: (1) **situational, never dominant** — if number-stacking beats the color game against *most* monsters, the knot (the differentiator) is being bypassed; **watch this specifically in playtest**. Scope is the whole distinction: an obvious best move in a *single* fight is fine — that's the §7.4 brain-rest beat — what's forbidden is a line that stays dominant *across* fights and bypasses the read. **A fight you can autopilot is pacing; a game you can autopilot is a balance failure.** (2) **real downside** — a race is only a decision if whiffing the kill hurts (the Alien's spike does this job); (3) **legible** — "its guard is 0, just race it" should be a *read the player makes*, not a hidden trap; lean on full information and the lookahead.

**Planned threat shapes (recorded, not yet buildable — need new structure).** The shapes above are all expressible by the static `[base, mult, anti, anti_type]` `Pattern`. These three need a richer system (persistent state / conditions / status effects — see the effect pipeline, `docs/adr/ADR-001`) and are parked until it exists:

- **Buff self** — the monster spends a round raising its *own* stats (e.g. +base or +mult), threatening a bigger hit a round or two later. *Needs:* monster stats that persist/accumulate across rounds rather than a fixed per-round line. Telegraphs via the lookahead, so the player can race or strip it before it pays off.
- **Debuff player** — the monster applies a *lasting* malus to the player beyond the single-turn anti — shrink a die, lock a slot, or reduce a stat for N rounds. *Needs:* status effects applied to the player → the effect pipeline / status system (deferred).
- **All in** — like **Spike**, a telegraphed lethal swing, but **breakable**: if the player deals ≥ X damage that round (or before it resolves), the all-in is interrupted/cancelled. Rewards racing it down. *Needs:* a conditional pattern that checks player damage against a threshold and aborts.

**Monster teaching roles (current roster intent).**
- **Alligator** — *familiarization*: low, near-identical rounds, so mistaking a turn or two costs little while giving enough turns to learn what's happening.
- **Ghost** — *teaches the core flow* (the flurry ↔ heavy read). May gain a Guarded round.
- **Alien** — *teaches that defense has limits*: you'll die if you don't commit to offense soon enough (a race-or-die spike).
- **Slime** — *the full workout*: rotates heavy → breather (telegraphed wind-up) → flurry → guard → spike. (Matches the live `.tres` pattern_list, breather included — see §5.3/§7.8 on why the breather exists.)
- **Slime Boss** — origin was an early test of the encounter system and how one big multi-hit feels; needs a real rotation (currently placeholder).

### 6.3 Elites & bosses — epoch-2 boss anatomy (drafted 2026-08-06, owner's principles)
Elites and bosses are distinguished by **more demanding rotations** (§6.1) — longer or nastier sequences of threat shapes, tighter spikes, and adaptive tricks — **not merely bigger fixed numbers.** A boss with huge static stats is a stat check; a boss with a vicious rotation is a fight. Under §8, the floor's boss is the manhunt's end (§8.4: found at threshold X, priced by tier, prize = the authored pick §8.3).

**The closing-window law (owner's two principles, unified).** A boss fight is a **closing window**: *lethal if you don't play around it* (the walls), and *later stages are not in your favor* (the closing). This is the game's DNA — cooling trails, leaking pools, unrecoverable HP, closing windows — compressed into one fight: act before the window shuts, at every scale.

**Three components, all on existing machinery:**
1. **The announced killer.** The lethal mechanic is telegraphed one round ahead via the next-pattern lookahead (the unwired "incoming:" slot — promoted to load-bearing boss UI). The kill round is an arrangement puzzle with death as the fail state; a correct read always has an out (§7.6 Into-the-Breach doctrine, §3.4 never lies). The boss kills you with information you had.
2. **The ramp — self-applied buff tokens, never silent stat creep** (owner ruling 2026-08-06). The boss escalates by buffing itself with **visible tokens on its own chips** (BASE/MULT/ANTI = its three token positions; corner grammar extends to the enemy board). The ramp reads as glyph + climbing pips — recognition, not arithmetic (§7.4). Escalation obeys the token law: the boss's newer buff overwrites its older one on the same chip (one token per position, geometric cap prices its ramp like ours). **The ramp is contestable — overwrite is dispel**: land your own token on a buffed chip and the buff dies (cause-tagged death event; the sacrifice archetype can farm enemy-board deaths). Counterplay costs the right thing: every token spent erasing boss buffs is a token not marking your dice — offense vs tempo-denial, one resource, zero new rules. The anti-turtle law falls out free: stalling feeds the ramp, so the fight taxes patience the way the rising floor taxes dawdling.
3. **The pattern game between** — the ordinary read-and-arrange combat where the player's engine (marks, clocks, token ecology §8.5) does its work. The fight's drama is two curves racing: the player's engine saturating vs the boss's ramp climbing — which crosses first decides the fight's character.

**Multi-life phases (owner ruling 2026-08-06).** Bosses carry **multiple lives**. Zeroing a life: **the boss's next pattern is skipped** (the turn the lookahead was showing dies with the life — a free planning round), and the boss **resets into its next phase** (new cycle, new ramp). This makes **burst timing the fourth answer to the announced killer** — race, defend, dispel, or *break the life before the slam lands*: when to fire your engine spike becomes a defensive decision. Rulings (owner-confirmed 2026-08-06): **no damage overflow at a life break** (the bar eats the rest of the ledger — the code's existing truncated-replay clamp semantics; a life is a death that doesn't end the fight; precise lethal §7.10 becomes boss craft, mult-overkill into a break is waste); **on break the monster does nothing that turn and its board is wiped — ALL tokens on it, boss-placed and player-placed alike, die** (owner-confirmed, hesitation resolved 2026-08-06: tokens apply-every-round, so a wiped debuff already paid rent — the break deletes future value only, and the player causes the break, so it's priced at the kill decision; persistence would make *delaying* breaks optimal, backwards from the climactic design; the wipe's deaths are cause-tagged — sacrifice food, own-token deaths included). **The player's own board never wipes** — only the contested territory resets. The break is deliberately **climactic**: full stop, board wiped, free round — the fight's loudest beat is the player's. Fight length = lives × per-phase ramp — designed arithmetic. Multi-pip life display → ui-spec lane.

**The ramp slope IS the rooms↔rounds constant (§8.6.1).** Fights end because the window closes, so target fight length is a designed curve, not a decree: tune the ramp, get the round count, and every §8.5 clock period and charge number inherits it. Declare the constant by shipping the first boss ramp and reading the sim.

**Engine note (Code):** boss buffs = Effects on a monster-owned host applying at its pattern seam (EffectHost is already owner-agnostic RefCounted); resolver unchanged — buffs modify the published pattern, `compute_outcome` stays pure. Enemy-board token positions need render channels (ui-spec lane).

---

## 7. Content Structure — Campaign

> **Status (2026-07-02, per §1.4):** the campaign is a **deferred onboarding wrapper** — a maybe, not a commitment. The §8 crafting run is the game being built and tested. Note that **§7.4–§7.8 are general doctrine** (pacing, gamble shapes, difficulty honesty, tuning discipline) that binds §8 equally; they live under this heading for historical reasons, not because they are campaign-scoped.

### 7.1 Acts (the early game)
The early campaign is **~6 short acts** designed to teach the system in layers so new players ramp into mastery:

- Each act contains **3 dungeons**.
- Each act delivers a slice of story, equipment upgrades, and one or two new mechanics introduced gently.
- Completing a dungeon → **choose one equipment** from its pool.
- **Acts 2, 4, 6** → completing a dungeon also grants an **extra equipment slot**.

Suggested teaching curve (defense modes named per §3.3; enemies described by the **threat shapes** they lean on, §6.2 — never as fixed whole-monster archetypes):
1. **Act 1** — Power × Repeat, basic drag-and-drop, armor (RED).
2. **Act 2** — evasion (GREEN) + Flurry-leaning enemies; first extra slot.
3. **Act 3** — strip (BLUE) + Guarded-leaning enemies; the offense-as-defense gamble.
4. **Act 4** — Position/order gear; rotation-heavy enemies (the right answer keeps moving, §6.2); extra slot.
5. **Act 5** — Multi-color and triggered effects; combo builds.
6. **Act 6** — Full toolkit, hardest bosses; final extra slot; bridge to endgame.

### 7.2 Dungeon structure
Each dungeon is **3 floors**:
- Each floor is a small map of **rooms** containing monsters or events.
- To advance to the next floor, the player must defeat that floor's **elite monster**.
- The **final floor contains both an elite and a boss.**
- Branching room choices let players trade safety for reward (an event vs. a fight vs. a treasure room).

### 7.3 Events & non-combat rooms
Events provide texture and choices: gambles, shops (spend salvage), forge/upgrade stations, relic offers, and story beats. They are the pacing valve between fights and a key source of build-defining relics. **For pacing to work, an event must be a *different kind of thinking* than a fight** — a narrative choice, a shop, a simple gamble — not another tight combat-style optimization, or it relocates stress instead of relieving it. Some events should be *purely* positive (a gift, a story beat at no cost) so the player gets a real exhale, not just a softer decision.

### 7.4 Stress, Pacing & HP Economy
The game runs **two different stresses on two different clocks**, paced independently:

- **Cognitive stress** (turn/fight clock) — the per-turn decision effort. Capped by keeping **fights short**, so the player never holds maximum concentration for long.
- **Attrition stress** (dungeon clock) — **healing inside a dungeon is scarce**, so HP doesn't come back and every fight matters. This keeps a low, constant dread running across the whole dungeon even though each individual fight is brief.
- **HP resets to full between runs — and carries across floors within one** (clarified 2026-08-06 against §8.4 descent: attrition is the depth limiter, so a run's HP is one continuous spend; the reset lives at the dock). Tension is per-run; one bad early fight can't doom your *next* run.

**The cardinal rule — never peak both stresses at once.** The genuinely miserable state is a hard puzzle fight *while* at low HP with no heal in sight. Place easy fights and relief events so the player is rarely maxed on both axes for long. In playtesting, watch the *stacking*, not the average.

**Computation load vs. decision load.** Two kinds of mental effort, only one of which is the enemy:
- *Computation* (arithmetic, simulating outcomes) is pure tax — exhausting and unfun. **Offload it ruthlessly to the UI:** live outcome previews for every candidate action, results shown before commit, damage-after-reduction rendered for the player. If the player ever multiplies in their head, fatigue is leaking. Corollary: **keep numbers small** (values 1–6, HP in low tens) so `base × mult` stays glanceable; once gear inflates numbers, the UI must do *all* the arithmetic.
- *Decision* (weighing a real tradeoff — armor-and-survive vs. strip-and-gamble) is the actual game. Spend the player's whole mental budget here.

**Recognition over retrieval (doctrine, 2026-08-06 — the StS lesson).** The player never *goes and gets* information: decision-relevant state is pushed onto the decision surface at decision time (the intent-system principle; our preview pipeline is its twin pointed the other way). And **automate any input with a dominant answer** — a choice where ~everyone clicks the same thing is a tax, not a choice (no upkeep phases, no confirm rituals, no journals). Run-scale corollaries live where they bind: the portfolio is never openable (§8.4), the shop precomputes every offer (§8.4), fate's marriage and forced extraction fire without bureaucracy (§8.3/§8.4), mods manifest where they act — tokens on the board, never a status screen to study. This is a UI acceptance test, not a vibe.

**No rest turns is the core fatigue risk.** With no default pass button (see below) and a forced action every turn, there are none of the "obvious" autopilot turns most turn-based games use to let the brain coast. Fix it through **encounter intensity pacing**: not every monster is a hard knot — design plenty of fights with an obvious dominant move (brain rest — dominant *within* a fight only; a line dominant *across* fights is the §6.2 degeneracy, not rest) and spike intensity on elites/bosses. Compose a fatigue rhythm the way a level designer alternates tense and loose rooms. Dice variance gives some of this for free; lean into it deliberately.

**HP is spendable, not just losable.** Pure "every point is precious" tips players into joyless over-caution and they stop taking the fun gambles. Let events trade HP for power ("pay 6 HP for this relic") so HP becomes a currency the player actively deploys, not only a meter they dread draining. Because HP refills between dungeons, spending it down inside one is a real, recoverable decision.

**Scarce healing sharpens every RNG moment — so RNG must always be *chosen*.** A bad swap-reroll or a big hit costs HP you can't recover, which stings. That's good *only if* the player opted into the risk. Lean on the full-information design: the player must always be able to *see and prevent* the catastrophic hit. The feeling must be "I took that because I chose greed over safety," never "a number I couldn't see mugged me."

**Passing is allowed by default** — committing without a swap/rotate (handing in the current hand) is a valid turn. *(Revised 2026-06-30 after playtest; previously "no pass button by default — forced churn as the anti-stagnation lever.")* The next-pattern lookahead (§6.1) still makes planning purposeful (position your color/slot layout for what's coming), and per-round reroll (each round deals a fresh hand) covers anti-stagnation, so a forced move is no longer needed. This was already the de-facto code behavior (Confirm was never gated on having moved). **Design follow-up:** confirm this framing and decide whether any forced-churn lever should remain anywhere.

**On requests to smooth the grind** — sort options, preview rerolls, auto-resolve easy fights — see **§7.9** (the optimization line): the doctrine for which player/feature requests we grant vs refuse. The pacing-friction prong lives there.

### 7.5 Risk events: gamble shapes
Risk/reward events all trade something for better loot, but *how* they're structured changes the felt stress far more than the raw numbers do. Two structures, very different profiles:

**Resource-cost gambles** — e.g. *"pay 5 HP for a 15% chance to upgrade the drop to legendary."*
- Stress is mostly *psychological*, and larger than the number implies. **Certain upfront cost + probabilistic back-end reward is the most regret-heavy shape there is** (slot-machine framing: you pay for sure, usually get nothing). Loss aversion makes a flat HP cost feel ~2× its size.
- It's *state-dependent*: trivial at full HP early, dangerous at low HP late — so it stacks worst exactly when attrition is already peaked (violates the §7.4 cardinal rule). The metric that matters is *when it's offered*, not the cost.
- Rules to keep the thrill without the corrosion:
  - **Flip the framing** to certain-reward / risked-cost ("make the drop legendary — 15% chance it costs 5 HP") — same math, far less regret.
  - **Higher proc + higher cost** trains less disappointment than low/low at similar EV.
  - **No total losses** — on a fail give *something* (a rare, or refund half the HP).
  - **Gate from low-HP offers**, or make the cost a % of current HP.
  - **One or two per dungeon max** — more turns the dungeon into a casino and the gambling economy outweighs the combat economy.

**Difficulty-cost gambles** — e.g. *"the boss gains +1 base damage; legendary drop chance is doubled."* Generally the **healthier** shape:
- The cost is **contestable by skill** (counter +1 base by putting RED in ANTI), so it's *competence* stress, not gambling regret — the good kind for this audience.
- It's **deterministic and visible** (the player sees the boss pattern and opts in with full info) — no variance-regret on the cost side.
- It **settles on the spot** — once the boss is dead the cost is gone; no attrition debt carried through the dungeon.
- It **spikes intensity at the boss**, exactly where pacing already wants the peak, and the penalty *constrains build choice* on that fight rather than just inflating a number.
- Watch-outs:
  - **Bigger failure tail** — losing the harder boss can cost the whole dungeon, so it's a high-stakes bet. Make the commit **irreversible and fully informed** (show the pattern before opting in).
  - **State the *effective* cost, not the raw modifier.** "+1 base" scales by the boss's mult (`base × mult`): +1 base on a mult-4 boss is +4/round. Communicate the real number.
  - **Define "doubled" vs. "guaranteed."** Doubling a small proc is a modest carrot for a dungeon-losing risk; a guaranteed legendary justifies a steeper cost. Pick deliberately.
  - **Ladder vs. §8.** This is the endgame penalty-for-reward mechanic appearing in the campaign; keep campaign versions mild so the endgame's *stacked* penalties stay distinct.

**Rule of thumb:** prefer costs the player *plays through* (difficulty, build constraints) over costs they *carry* (HP, lasting debuffs); prefer *risked cost / certain reward* over *certain cost / risked reward*; and always make the gamble a fully-informed choice.

### 7.6 Perceived vs. real difficulty (deceptive difficulty — the honest kind)
**Target: the player judges a fight ~50/50 while actually winning ~90%.** Humans are loss-averse (a loss stings ~2× a win) and bad at probability — we remember losses and forget routine wins — so a *genuinely* even fight feels brutal and a true 85–90% win rate is *remembered* as a coin flip. Designing for high *perceived* tension and low *actual* failure is good craft (Sid Meier's Civilization fudged combat odds in the player's favor for exactly this reason).

**But there are two ways to open that gap, and only one is allowed here.**

- ❌ **Fudge the numbers** (display ≠ reality, secret low-HP buffers, fudged hit chances). Effective in many games, but it carries a **betrayal risk** — when players catch the lie they stop trusting the game's information (the XCOM "95% and I missed" problem). For *this* game it's disqualifying: the whole design rests on full information + deterministic resolution + "a correct read is a *guaranteed* payoff" (§3.4). Fudging saws off that branch, and our players — trained to reason from visible numbers — are the most likely to catch it. **§3.4 stays sacred. Never lie about a number.**
- ✅ **Present honest-but-intimidating situations.** Never lie; aim the player's misjudgment at the *situation*, not the math. The threat is real and fully visible, but a correct read almost always has an out. The ~90% comes from "a competent line survives," not from a hidden buffer. This is the Into the Breach model (perfect information, boards that look unwinnable and almost always aren't), and it's the model we use.

**The lever is already built in: visible big numbers + the floor-math (§3.4).** A `2 × 8` attack reads as "16 incoming, I'm dead" to a novice and is a trivially gutted threat to anyone who's internalized the system. The deception lives entirely in the gap between novice intuition and the real optimal line — which means it's not a lie, it's a **skill gap**, and closing it *is* the game. The same gap doubles as skill expression and the "feel clever" dopamine (§10.2).

**Caveat — it expires with mastery.** A master eventually perceives the true ~90%, the threats stop scaring them, and the engineered tension evaporates. That's a clock, not a flaw: the campaign is where deceptive difficulty does its work; the **endgame penalty dungeons (§8) are what re-supply *honest, opt-in* tension** once players see through the early illusion.

### 7.7 Tuning win-rate vs. tension — tune *shape*, not *level* (sim-backed)
The central tuning worry: raise the win rate *without* losing the "one more round and I'd have died" feeling. Those two normally trade off — and a Monte-Carlo of the live build (optimal-ish AI, **pre-breather gauntlet — baseline 66%**; the breather patch later lifted the baseline to 76%, see §7.8 — don't mix with §5.3's tables) shows exactly when they do and don't.

**The trap: tuning the *level*.** Raising base HP (or cutting damage across the board) raises win% but *fattens the margin* — players finish with more buffer, fewer near-death wins, the sliver feeling fades. In sim, +6 starting HP took win 66%→83% but dropped the "next-attack-would-have-killed-me" win ratio 62%→53% and halved brink (≤5 HP) wins. **This is the move to avoid.**

**The fix: tune the *shape* of the outcome distribution** — kill the catastrophic tail and add a visible floor, so runs cluster *just above* death instead of shifting up. Because the deaths come from *variance* (a chunk of runs arrive at the boss on fumes), not from the mean. Levers, ranked by fit to the goal:

| Lever | win% (from 66) | near-death-win% | buildable now? |
|---|---|---|---|
| +6 base HP (level) | 83 | **53 ↓** | yes — but it's the *wrong* trade |
| Pre-boss partial heal (top-up entering boss) | 83 | 64 (held) | **yes** — needs only a rest/heal beat |
| Reduce early-fight *peak* chip (lower variance) | 70 | 62 (held) | **yes** — pure pattern tuning |
| **One-time "last stand" (survive a lethal hit at 1 HP, once/run)** | 84 | **72 ↑** | **no — needs the relic/effect system (deferred)** |

**The standout is the last-stand / extra-life**, because it raises win% *and sharpens* the brink: it converts deaths into hang-by-a-thread survivals, so you win more *and* end more runs at 1 HP (near-death-win ratio rises to ~72%). It's the legible safety net of §7.6 (you see it, you see it fire — no hidden fudge), in the family of Slay the Spire's Lizard Tail / Hades' Death Defiance.

**Reality check — the last-stand is not buildable for a long while.** It's a relic, and relics need the effect pipeline (`docs/adr/ADR-001`), which is deferred until the core loop is validated. So *near term*, the win-rate-with-tension dial is the two buildable levers: **a pre-boss partial heal/rest beat, and lowering the variance of early-fight chip** (cap the peak-damage rounds, not the average). Those alone moved the sim toward the target without touching the boss. Park the last-stand as the eventual best tool, to add once the relic system exists.

*Caveats:* numbers are directional, not final — the AI is a 1-ply greedy (no lookahead), and the heal/last-stand were modeled as always-on. As an actual relic the last-stand only helps runs that *have* it, which also makes "do I have my safety net this run?" its own tension.

### 7.8 The math is volatile by design — sim before you ship a number
The combat math is **intentionally volatile**: small inputs produce large outcome swings (a single breather round moved the baseline win rate +11 pts; a `+1` stat swings 7–22 pts). That's the desired *player-facing* property — small levers, big drama, knife-edge margins. But it's louder than any one mechanic, because **four compounding layers stack**: (1) multiplicative damage `base×mult`, (2) factor-reduction with **floors** (cliffs, not slopes), (3) **persistent-HP attrition** (upstream chip decides downstream fights), and (4) a **multi-fight gauntlet** (per-fight effects multiply into the run). Each amplifies the others.

**Working rule: never ship a number — a stat, a monster pattern, a relic — on intuition. Sim it first (`tools/balance_sim.py`).** Designer intuition is unreliable here *by construction*; in building this doc the gut guess was wrong more than once (the 6-cap barely matters; offense erodes tension more than defense). Harness the volatility for the *player's* drama; contain it in *your* tuning by measuring every change. Prefer steering power toward the self-limiting levers (floor-capped defense, last-stand) over the uncapped ones (multiplicative offense), so the swings land on the player's tension, not on your balance.

**The value curve is concave — a `1→2` is worth far more than a `6→7`.** The leverage lives at the *bottom* of the die range, not the top, for three reasons: (1) **relative jump** — `1→2` doubles a factor (and `base×mult` doubles your damage); `6→7` adds ~17%. (2) **Escaping the dead zone** — a `1` is a near-wasted die: `mult=1` deletes the multiply entirely (one hit, no "repeat"), `base=1` is minimum damage, `anti=1` barely mitigates; raising it un-wastes a whole slot, whereas `6→7` just nudges an already-good die. (3) **The anti floor wastes the top** — once your anti can floor a monster factor, more anti does nothing, so high anti values are dead weight. This concavity is the root cause of the §5.3 relic results: floor-raising relics (mulligan-worst, keep-best, `+N`) dominate because they *eliminate low dice*, and the 6-cap is irrelevant because the power was never in exceeding 6. Two surgical levers fall out: **to globally calm variance, shift/compress the die range up** (e.g. 2–6 or 3–6 — kills the swing without touching the ceiling); and **`mult=1` is the single most-punishing roll** — a mult-slot floor of 2 would remove the worst-feel hands while leaving base/anti volatile.

### 7.9 The optimization line — requests we grant and refuse

Optimization can soak the fun out of a deep game, and players push for it through reasonable-sounding requests ("just sort my options," "let me see the reroll," "auto-resolve the easy ones"). Each is locally helpful and globally corrosive. This is the doctrine for which to grant and which to refuse. It governs the **interface / feature axis** of over-optimization; the **emergent-dominant-strategy axis** — a single line like race-everything that bypasses the read — is §6.2's job, countered situationally and never by removing the option.

**The bright line: the UI answers "what *would* happen?", never "what *should* I do?"** Render every outcome; recommend none. No rankings, sorts, suggested moves, auto-arrange, or win-%. The subtle part is the crux: **the ordering is the danger, not the data.** A player sweeping the knob through candidate outcomes is *play*; an enumerated, *sorted* list of those same outcomes is *judgment-removal*. Same numbers, opposite verdict — so the test is never "does this show information?" but "does this rank the choice for them?"

**Triage any request by the kind of effort it removes:**

- **Arithmetic / mechanical → always grant.** Offloading computation is a *precondition* of the loop (§1.2, §7.4), not a concession — show products, damage-after-reduction, thresholds.
- **Judgment → always refuse.** Anything answering "which move is best": rankings, suggested arrangements, win-%, auto-arrange.
- **Risk → refuse *free* removal.** No reroll previews, no undo-past-reveal, no pity timers. (Designer-side variance shaping and progression-*purchased* control stay legal — the player may *earn* safety, never be handed it for free; §7.4, §7.5.)
- **Rhythm / pacing friction → investigate, never grant directly.** "Auto-resolve the easy fights" is a *diagnostic*, not a feature request: the fight is either a working rest beat (decline — the lightness is intentional, §7.4) or dead content (fix the fight, don't skip it).

**Boundary example — "kill on N+" is legal.** It states a *fact* (you reach lethal at N), not a *recommendation* (you should race) — it tells the player what would happen and leaves the should-I-go-for-it decision entirely theirs. Sitting so close to the line is what makes it the useful test case (and its own tuning problem — §7.10).

**Meta-rule: take the location, discard the prescription.** Players are excellent reporters of *where* it hurts and unreliable prescribers of *what* to change (wave-1: "swap feels like a draw" was the real signal; the fix was threshold legibility, not the implied "make swap safe"). **Watch-list:** deeper lookahead (§5.2.G — one step is rationed on purpose) and "just tell me what to do" (the purest judgment-removal, easiest to grant by accident through over-helpful onboarding).

### 7.10 Kill-threshold legibility (a tuning target)

When the UI shows a kill threshold ("kill on N+", §7.9), that N *is* the kill probability made visible. On a d6 reroll: N=2 → 83%, N=3 → 67%, N=4 → 50%, N=5 → 33%. The push-your-luck sweet spot is the band **N ∈ [2, 4]** (50–83%) — "I can usually do it, but it's a real gamble," where the 제발 lives. Below 2 (kill on 1+) the gamble is dead (a free kill); above ~4–5 it stops reading as "go for it" and starts reading as RNG mugging you.

**N is not a knob.** Because damage is multiplicative, the threshold is emergent — roughly `HP_remaining ÷ partner_factor` — so it swings across the whole range with the arrangement and how chipped the monster is (`6×6 = 36` vs `2×2 = 4`). You cannot *set* N; you can only shape its **distribution**, via the three upstream levers §7.8 already names: the die range, monster HP and chip-curve, and the pattern values.

**Target:** *when a kill threshold is shown at all, it lands in ~[2, 4] for ~95% of those cases.* The condition matters — this applies to **race-eligible** turns only. On a turtle turn there is no kill to reach, and the UI showing *no* threshold is correct and legible ("this isn't a race turn"). Forcing every turn into the band would delete turtle turns, which we want.

**Sim to verify (don't guess the number, §7.8):** across the gauntlet's race-eligible decision points, measure the distribution of N, and test whether compressing the die range (2–6 / 3–6) and flooring mult at 2 pulls ~95% of it into [2, 4]. Queued for Code Claude.

---

## 8. The Crafting Run (core structure — the game itself)

*(Rewritten 2026-07-02 from "Content Structure — Endgame (self-scaling dungeons)." This is the spine: the campaign (§7) is a deferred wrapper around it. Persistence and stake rules are canonical in §1.4 and not restated here.)*

A run is a single crafting session: **the journey to one piece of gear.** At run start the player declares the target by choosing the stake — **which slot to craft is which voyage type to sail, and which slot goes empty** (§8.1: the staked item is molten); the choice shapes the **voyage frontier's** offers, and the run proper begins by picking **one of three offered voyages** (§8.4). The run is a chain of **~6 short maps** per floor (one combat encounter each, ~2–3 min; numbers are first-pass per the doc header). Each cleared map adds a component to the item **visibly, on screen** — the item assembling across the run *is* the reward arc, peak-ending at the bank. You choose the maps ("a series of random maps that you choose"): routing is the macro decision layer above combat.

### 8.1 The vessel (acquisition model, revised 2026-08-05; slot-typed 2026-08-06 — supersedes the pick-and-assemble draft of 07-02)
The player raids with **four gear slots — and the voyage's target slot is the empty one: the vessel** (owner ruling 2026-08-06: each voyage type crafts a specific slot, and that is the slot you sail without). **The staked item is molten — nothing of it works during the run** (it's on the forge): upgrading your best weapon means raiding without your best weapon, so crafting difficulty scales with the quality of what you're improving, priced by structure instead of a tuning table — and §8.3's "retiring a piece is rare and momentous" becomes mechanically true. Each voyage type is a distinct loadout configuration (fighting without armor ≠ fighting without weapon): four run archetypes from the same content. Every mod found in the run can come aboard the vessel, where it is **live immediately** — the finds visibly refill the hole (the §8 reward arc, now mechanical: hole → overgrowth → sculpted piece), and the vessel compounds into temporarily the strongest slot the player will ever have. Every find is therefore a **field test**: you play with everything you take before you ever decide what to keep. The run's product is still one piece of gear (§1.4) — made by **overgrowth and pruning**, not piece-by-piece assembly: the vessel swells past any legal item, and extraction sculpts the real piece out of the block (§8.3).

**Mods are typed: prefix and suffix — the classifier is spatial (owner ruling 2026-08-05, supersedes the arithmetic/policy classifier):** ***prefix applies to dice, suffix applies to slots.*** Die-scope effects (die-marks, face-value manipulation, anything that travels with a die) are prefixes; slot-scope effects (slot-marks, furniture, territory) are suffixes. Decidable by pointing, and rendered directly by the token corner grammar (ui-spec §5.1: die-corner top-right, slot-corner bottom-left). *Rider:* effects targeting neither (capacities, HP/system, meta-effects) classify by adjacency — die-economy → prefix, board/system → suffix — ruled per node at authoring. The old classifier survives as **correlation, not law**: dice carry values so prefixes trend arithmetic (**sim-watched pool**); slots carry context so suffixes trend behavioral (**playtest-watched pool**). A finished gear piece carries **one of each**, which makes every item **a cell of the die-mark × slot-mark pairing matrix — a traveler married to a territory, a miniature alignment kit**; the marriage stays incommensurable, and a gear's two beads are its kept prefix and suffix *(Design synthesis — ⚑ owner confirm, now presumed-operative)*. Telemetry prediction: drum discipline maps to archetype — die-builds pigeonhole prefixes, terrain-builds pigeonhole suffixes; the run log reveals the build from the curation pattern alone.

**Drum dynamics — every pickup is three decisions at once.** Because extraction drafts from the vessel (§8.3), accepting a find adds live power now **and** a ticket to your own lottery drum: greed dilutes the draft, discipline concentrates it. The levers: **refuse** (purity, at the price of a weaker raid), **duplicate** (copies weight the drum toward a target), **pigeonhole** (carry ≤3 of a type and all of them are guaranteed to surface at the ceremony — *among window-eligibles only, §8.4: the window is absolute*), and the Hades-class curation verbs — **prune** (delete a find mid-run: purifies the drum but forfeits its live power for the rest of the raid), **trade** (swap a find for a draw; fixes dilution without the power loss), and **sell** (added 2026-08-06: hand a mod to the broker for info — prune with a rebate). Prune-early is paid in run-strength, ban-late (§8.3) is paid in tokens — curation instruments, self-priced, no rule needed. Curation verbs live in shops and occasional rooms (info's strong sink, §8.4); **pruning scarcity is the balance knob** — abundant deletion walks the system back to cherry-picking.

**Broker laws (selling mods, 2026-08-06; law 1 re-based 2026-08-17 — three containments, all fiction-backed):** (1) ~~hot money / short shelf~~ **sale-noise** (§8.4 pool model): sales pay into the pool at once but permanently raise your leak — you still cannot fence your way to the boss window, now by acceleration instead of expiry; (2) **the broker refuses copies** — a duplicated mod is a leaked secret, worth nothing (kills the duplicate→sell printer with fiction instead of an exclusion table); (3) **selling happens at broker rooms only** — you carry the goods, so junk occupies the drum until you reach a broker (distinguishes refuse-at-drop from sell-hauled, and creates routing pull). The sale still forfeits the mod's live power — "am I strong enough to shed this?" stays a real question. *Sim watch (epoch-2): sale rate vs floor-rise is a new governor coupling.*

**The stake's anatomy (2026-08-06).** The stake — the item under construction / the brought gear (§1.4) — is the run's shape: its **tier caps extractable mod depth** (the eligibility ceiling, §8.4 window), its **specialty skews and unlocks the offer pool** (the shaper-influence machinery homes here, not in mid-run pickups), and its tier **sets the entry floor** (§8.4 descent). Choosing the stake at run start is the crafting session's opening move. Eligibility is **visible at the drop** (lock glyph — a known constraint, never a ceremony gotcha); ineligible finds stay live all run (field-testing = the demo effect) and sell to the broker.

**Corollary — no inventory, still.** The vessel is run-state; kept mods *become the new gear piece* at extraction; discards burn. Nothing accumulates outside the four slots — no mod-stash, no material piles. The no-inventory line holds at the exit, not just the entrance.

### 8.2 Juicing — the penalty treadmill
> After clearing a map (or defeating a monster), the player may take on an **added penalty** in exchange for **higher-quality offers** for the rest of the run.

Difficulty stays a player-authored dial: the game gets exactly as hard as the player chooses, and the offers scale to match. Theorycrafters get their sink — a build is "good" insofar as it can carry deep penalty stacks. Guardrails (kept from the original endgame spec):
- Penalties are **legible and pre-committed** (you see exactly what you're signing up for).
- Reward scaling favors **offer quality and selection**, not raw power, to protect the meta.
- The off-ramp is **partial extraction (§8.3)** — every deepening is opt-in and escapable.

### 8.3 Extraction: the ceremony (revised 2026-08-05 — the tension engine, now with the harvest draft)
At any map boundary the player may **extract** — run the ceremony on the vessel as it stands — or push deeper, growing the pool at the risk of losing the whole block (death forfeits the entire vessel; banked gear never at risk, §1.4). **You always risk the superset and keep the subset**: the stake grows monotonically with greed, automatically.

**The ceremony (the harvest draft).** The hold carries **one prefix + one suffix**. From the vessel, **3 prefixes and 3 suffixes are drawn and randomly married into three pairs — (p1,s1)(p2,s2)(p3,s3) — and the player keeps one pair**, which hardens into the new gear piece. The marriage is the system's **order-statistics throttle**: free cherry-picking would make every piece best-of-run (E[max of 9] — gear inflation, perfection routine, content burned); the draft keeps gear *representative-of-run*, keeps perfection asymptotic with no extra machinery, and diversifies the gear population (maxima converge; samples differ). The pick itself is **incommensurable by construction** — a number married to a personality can't be ranked by arithmetic, so the ceremony stays a judgment forever (§7.9's bright line, enforced by the type system).

**The exit ladder (2026-08-06 — control scales with how you left).** Three exit tiers, ranked by purchased authorship: **plain extraction** (voluntary below-boss exit, or the forced exit when the trail goes cold, §8.4) — the draft is drawn and married, but **fate assigns the pair**; **token-assisted** — bans/rerolls/re-pairs still function on any voluntary exit (the mid-tier rung); **the boss-authored pick** — killing the floor's boss is what purchases **pick-1-of-3 among the pairs**. The final pick is the boss's prize, not an entitlement — the crescendo *buys* agency. Curation < tokens < boss-pick: three rungs of the same ladder, each purchasable, none free.

**Control is purchasable, never total** (§7.9's progression-purchased control): **bans** shrink the drum, **rerolls** redraw, **re-pair** reshuffles the marriage, and the endgame surgical token **swaps partners between pairs** — earned via voyage activities and meta-progression. Levers, cleanly split: *depth and curation buy the pool's mean; tokens buy the percentile; boss tier buys the sample size (§8.4).* The intended arc: early game keeps what the hold gives (**bestowed** meaning — fate's souvenirs, scavenger provenance); endgame curates precisely (**authored** meaning). The marriage RNG is the one throttle no curation can beat — that is its job; tune it knowing it's the last wall.

**Multi-floor ceremonies (2026-08-06).** Each floor's boss runs its own ceremony, drafting from the **whole run's vessel** (the deep floor enriched it) through that boss's eligibility window (§8.4). The carried item stands beside the new pairs as the **standing option** — always takeable. Corollary, **the rescue pick**: an uncrafted low-tier gem *expires in eligibility* the moment you descend past its band — craft it into the item now (preserving it forever as the standing option) or watch it demote to sell-fodder. Extract-the-sure-thing-or-chase-the-depths, reproduced at the granularity of a single mod, for free.

**§7.5 guards (law, not intention)** — this is the certain-effort/probabilistic-reward shape at the peak-end moment, the most regret-dangerous structure in the doctrine: (1) **never zero — and assignment is legal only where authorship was purchasable** (rewritten 2026-08-06: fate may assign the pair on a plain exit *because* the boss-pick, tokens, and curation were all on sale; an assigned outcome with no purchasable alternative would violate the guard); (2) the downside is **self-authored** — the drum's floor is the player's own in-run curation, and the plain exit is the player's own routing; (3) **control must be plentiful for the invested** — variance for the unprepared, near-authorship for the prepared; (4) **playtest tripwire (re-aimed 2026-08-06)**: watch the *plain-extraction* exits specifically — if testers who were forced out say "the run was ruined at the door," control gets cheaper. Frame as *loading the hold* — choosing treasure — never as discarding finds. Edge rules: under-stocked types produce **partial gear** (legal, lesser, bankable); duplicates legally weight the drum.

**Provenance (named design goal).** Every piece is born from a specific raid — field-tested, chosen at the run's peak-end moment, stamped from the run log (*"forged in the third ring, extracted at 2 HP, seven finds released"* — auto-lore from telemetry, zero authoring; the mechanized sprinkle). Player names the piece at the ceremony. **Meaning requires longevity**: the economy favors upgrade-in-place (deepen ceilings on existing pieces) over replacement; retiring a piece should be rare and momentous. Flaws make the biography — drafted gear has quirks, and quirky gear is personal gear; best-of-9 gear would be optimized and anonymous.

### 8.4 The dungeon: rooms, routing, and the hunt (rewritten 2026-08-06 — the information economy; supersedes the 07-02 "run currency")
**The frontier.** After each cleared room the player is offered **exactly 3 next-room options**; deeper map structure is not visible. The fog is canonical: you cannot route *to* the rooms you want — you steer by picking among the three visible cards, and the deeper distribution is shaped upstream (voyage skew, hazard election). Steer the distribution, not the path. (Run-scale twin of §6.1's one-step lookahead. Do not add full-map visibility later: it collapses the frontier pick into pathfinding.) A room card shows **the threat, the reward, and the room's info payout** before you commit (full-information doctrine, §6.1/§7.6 — first-pass lean; if the card overloads the phone, degrade threat detail before reward or payout detail).

**The hunt (the information economy — REWRITTEN 2026-08-17, owner's revision; supersedes the 08-06 parcel model).** The run's sole currency is **information: the warmth of the trail to the current floor's boss.** One number — **the pool** — doing three jobs: threshold score, decay clock, wallet. The fiction is still the ruleset — the trail cools on its own, faster the longer the hunt runs; fellow hunters pay for leads — so every rule below is guessable before taught. *(Why the parcel model died: heterogeneous expiring parcels were hard to make legible, and early-room income was doomed by design — a room-1 parcel expired long before threshold X was in reach. Under the pool, room-1 info is real wealth until the leak claws it back.)* Laws:

- **One pool.** Info is a single fungible number. No parcels, no shelf-lives, no portfolio surface — the pool and the leak preview are the whole UI.
- **The leak.** Every room advance — including skips and frontier rerolls — the trail cools: the pool loses a **random amount, previewed before you commit to the room** (chosen-RNG law: you always see this room's coming loss; a hidden leak is illegal), and **the leak grows every room** — the run-length governor. The asymptotic guarantee is unchanged: leak growth is unbounded and monotonic while all income is bounded, so every build loses to the trail in the limit; the leak's growth curve is a **world constant, unmoddable**. "Stall capacity" stays the named sim stat (tuned at the max-econ ceiling).
- **The threshold.** Pool **≥ X = you've found the boss** (the boss room enters the frontier). X moves with boss tier (below).
- **Zero = cold.** Pool at 0 — the trail is cold: **forced extraction** (the plain exit, §8.3). The 08-06 rising pursuit floor is **retired**: the escalating leak already does its job, and zero is the most legible floor there is.
- **The wallet.** Spending draws the same pool — every purchase visibly trades hunt progress ("is this gear worth three rooms of my hunt?" is glanceable arithmetic). Candidate customer (Code's 08-17 flag): a **priced mid-run mod-removal verb** fits here — curation paid in trail-warmth. **Sole currency, never banked** (§8.1 corollary upheld); **run-start info is issued, never saved** — every run opens with a **dossier** (the contract's seed, sized well below X: funds the opening tempo, never shortcuts the hunt). Meta-progression may later upgrade dossiers (hook, deferred).
- **Sale-noise (replaces the scarcity–shelf-life law).** Selling finds to other hunters pays into the pool at once, but **every sale permanently raises your leak rate** — fencing your finds is loud; someone else now walks your trail. This contains sell-to-the-boss structurally (heavy selling accelerates your own governor — you cannot fence your way to the window; the old hot-money containment, re-implemented in leak terms). Sim inequality: max-sales builds must still lose the window. **Blood** unchanged: fresh info at a savagely per-purchase-scaling HP price, clamped at 1 HP; bought info counts fully toward the threshold.
- **Hazard re-authoring:** shelf-based hazards die with the parcels; **leak hazards** replace them — "leak +N" ✓, "leak twice per room" ✓, "sales are louder" ✓ (all texture-legal per the threshold discriminator); a hidden-leak hazard ✗ (violates the preview law).

**Room reward types** (the frontier draws from these; pool weights are authoring surface):
- **Crafting rooms** — present finds; accept-or-refuse feeds the vessel (§8.1: live power now and a ticket in the extraction drum). Curation services (prune/trade) appear here and in shops.
- ~~**Odds rooms**~~ **Retired 2026-08-06** (owner: "lost their place in this scope") — their jobs were absorbed: macro steering → voyage skew + hazard election (§8.4 dock), micro steering → routing among *visible typed* boon previews (the frontier itself became the steering verb once cards got legible), guarantees → commissions (§4.4). Kept in the trail: if card legibility is ever reduced, this room type is the fallback steering instrument.
- **Resource rooms** — healing, boons, info caches: immediate, this-run-only. **All boon rooms offer skip** (owner ruling 2026-08-06) — the decline half of pick-1-of-3-or-decline, universal: *nothing enters the run-state unelected* (build discipline needs the empty hand; fate's extraction pair and elected-risk afflictions remain the two lawful exceptions).
- **Shops (pool-appraised — hunters you meet; re-based 2026-08-17).** The shop does not take payment-picking; it **makes ~3 offers scaled to your pool** — quality is the seller's appraisal of your trail-warmth; the player only recognizes and picks (§7.4: the arithmetic never crosses the counter). "Always a good buy" is a *generation guarantee*, and walking in with a fat pool is a self-built jackpot moment. **Fiction re-skin (post-pivot, 2026-08-17): the broker and the trader are *fellow hunters on the same floor*** — rivals and colleagues who sell leads, barter gear, and buy your surplus finds. This explains why they pay for info (they're hunting too), populates the procedural episode frame with recurring NPCs beyond the cast, and makes sale-noise diegetic (selling your leads means someone else now walks your trail). Stock includes crafting operations, boons, **affliction cleansing** (§8.5 curse law), and the mod-buying counter (§8.1). Shops come in two identities (owner 2026-08-06, supersedes the 07-02 pair): **the broker** (deals in secrets — this bullet) and **the trader** (deals in goods — mod-for-mod barter, both sides visible, strict upgrades legal — the room is the price; `docs/room-book.md`). **Guaranteed stock (owner ruling 2026-08-06): every broker always carries both directions of the HP⇄info exchange** — sell HP for info (the blood counter) and **buy HP with info** (the healing counter — the heal economy's purchasable income side). Self-limiting by construction: heal purchases drain the same pool the threshold measures and the leak erodes, so staying alive and staying hunting compete for the same number — purchased sustain can never become infinite stall; the governor guards it free. **The spread (binding, mod-proofed 2026-08-06):** healing's info-per-HP price dwarfs blood's payout — every round-trip is strictly lossy **as a post-mod invariant** (a briefly-profitable pump would be a dominant ritual at every shop, §7.4's sin as an exploit). Implementation: **exchanges are not gains** — event-shaped info mods (+X per gain) trigger on world earnings (rooms, bosses, contracts), never on exchange proceeds (blood or mod-sales); % purchase power may cheapen heals (the intended greed converter) but never flips the sign — tuning obligation is one inequality: heal price ÷ blood payout > max purchasable discount. Mods may narrow the spread, never flip it; per-purchase scaling remains the backstop. Sale income buys heals (*selling trash to stay alive* is the looter's loop — priced by its own noise); info→HP is also the greed build's most direct converter (§ greed-spiral guard). **Every offer card previews its cost against the pool and the coming leak** — shopping yourself out of the raid is legal, visible, and never discovered afterward. **Shops are staged (owner ruling 2026-08-06 — the commit law generalized):** snapshot on entry, restore-to-default button (no StS save-scum-to-undo; mobile misclick insurance), **the basket commits at the door** — shop-triggered effects ("whenever you buy X…" relics — legal!) fire on the *committed* basket at exit, and **randomness never resolves inside the undo boundary** (pre-rolled and visible before entry, or sealed until departure). Only casualty: mid-shop mystery reveals informing same-shop purchases — peek-scum bait, good riddance. Code note: this is the staging/commit seam verbatim — staged trades are a dry preview, exit is the dispatch.
- ~~**Structural rooms**~~ **Retired 2026-08-06 — replaced by frontier verbs (owner):** at any frontier the player may **skip** (advance past all three offers) or **reroll** (redraw the three), each costing a full tick — shelf-lives age, the floor rises, nothing earned. Unbounded by rule because the governor prices them: a skip-chain is a fast march to forced extraction (legal, occasionally correct for a doomed run), reroll-fishing chills its own trail. "Add rooms" is obsolete — run length is a solvency state (income vs floor-rise), not a slot count. Grammar note: all three scales now share one shape — three offers + priced control (ceremony: tokens · voyage board: paid rerolls · frontier: tick-priced skip/reroll).
- **Elite rooms** *(2026-08-06 — the fate room, `docs/room-book.md`; owns the tier dial)* — elected hard fights whose reward menu is leverage over the climax: **raise the boss / weaken the boss / take a token**, or skip. The dial always costs an elite; tokens' in-run income lives here (§8.3's "voyage activities" defined). Raising moves X up with it (a deeper target demands deeper intel), buys **breadth never depth** — more drafted pairs at the ceremony, more tokens, a fatter descent dossier — and raises the draw's floor via the eligibility window (below), which can **evict low-tier mods from the draft**: the dial is a real decision keyed to your vessel, not a pure greed knob. Lowering runs it all down (reachable salvage rung for a failing run; the pick shrinks accordingly). Always available via routing; the room slot is the fee.

Baseline floor stays ~6 rooms (§1.4); the economy bends it (first-pass bounds 4–9 — solvency, skips, and rerolls, not room slots).

**Info mods (owner + Design, 2026-08-06).** Gear may carry information-economy affixes — safe here in a way Magic Find never was, because **output is capped at one item per run by law**: info mods are *tempo* mods (reach, shopping, window slack), never drop multipliers, and every info bead is a combat bead forgone in a lethal game — the greed archetype trades real teeth. **Constitution:** (1) **the governor's guarantee is asymptotic** — leak growth is unbounded and monotonic while all income mods are bounded (bead slots + breadth ceilings), so every build loses to the trail in the limit; *mods rent time, never immortality* (owner's catch: income mods ARE stall mods — the run is a race of leak vs income, so the governor is tuned **at the max-econ ceiling, not baseline**; **stall capacity** = named sim stat, target ≈ +2–3 rooms); the leak's growth curve is a world constant, unmoddable. (2) **Deepen the card, never lengthen the sight** — info mods may add detail to the visible step, never extend the fog horizon (full-map creep kills odds-rooms, per the frontier warning). (3) **Conversions are contained by their own noise** (sale-noise, §8.4) — every future exchange slots in by asking "what does this payment cost the trail?" **v1 family (re-based 2026-08-17):** **+X info per gain** (event-shaped, flattens variance) · **% purchase power** (spend-side only — inflates the seller's appraisal, never touches threshold/leak math; the safest percentage) · third slot re-opened by the parcel retirement — lean: **quieter fencing** (reduces sale-noise; may narrow the noise, never zero it — ⚑ pin). The leak's growth curve itself stays unmoddable (world constant). Parked: % info gained (the axis's second source, later, per breadth directive — note it's a stealth difficulty mod, inflating threshold reach). **X-per-Y-held-info: never a mod family** — at most one keystone-grade elected suffix (the greed capstone; the leak forces it into a flow engine (the pool erodes per room) so §7.4 holds within fights, but it inverts the spend calculus — sim watch-item as the max-stall build). Taxonomy: info effects are board/system-side → suffix-class (adjacency rider), playtest-watched pool. **The greed-spiral guard (owner's catch, 2026-08-06):** info builds have the least power and do the most rooms — reward denominated in the currency they sold; the archetype is viable only through its two converters: **the vessel's compounding** (more rooms = more live finds = back-loaded raid power — greed is a *scaling* fighter buying time to scale, not a weak one fighting extra) and **the shop as its weapon rack** — *binding requirement:* the boon shelf must be strong enough to serve as a build's primary power source, or info mods are a trap dressed as an option (the §8.2 "offer quality not raw power" restraint applies to juice rewards, NOT to shop stock). Sim stats: greed-build early-window survival; **greed-build boss winrate** (the number that decides whether the archetype exists).

**The voyage frontier (specced 2026-08-06 — the room grammar, one scale up).** Runs begin, and floors chain, through the same pick-1-of-3: after the stake is declared the player is offered **three voyages** and picks one; after each boss, **extract or pick among three deeper voyages**. The structure is fractal — one learned shape at two zoom levels — and the fog law generalizes: *at every scale you see one step ahead and steer the distribution, not the path.* A voyage card shows four §7.6-honest facts: **biome / offer skew · boss tier + its threshold X · seed dossier size · the first room's reward** (the concrete carrot a novice picks by; the skew line the veteran reads — one card, two skill readings). **Offers vary in boss tier and in starting info** (owner ruling 2026-08-06): a fat dossier on a low boss is a milk run, a thin seed on a raised boss is a hard contract — the voyage menu is a **diegetic difficulty select (a job board)**, priced in the run's own currencies, no difficulty menu anywhere. **Voyages are slot-typed** (2026-08-06): the declared slot is the voyage type — offer pools are slot-appropriate *by construction* (the type IS the skew; the old declaration-bias knob shrinks to fine-tuning within the slot's pool), and **deeper voyage offers keep the run's slot** (one run, one item, one slot at any depth — a mid-run switch would orphan the vessel; deeper offers vary biome/tier/seed, never the target). **Dock juicing (owner ruling 2026-08-06):** *before* the offers are generated, the player elects **which hazard types they are willing to face** — juiced voyages grant better rewards and harder runs (reward scaling per §8.2's guardrails: offer quality and selection, not raw power; hazards legible and pre-committed). Hazards are authored as **texture, never stat taxes** (behavior changes, new constraints — the Hades Pact lesson: players love Forced Overtime and yawn at Hard Labor; see `docs/design-lineage-2026-08-06.md`). **The one-directional law (2026-08-06, the forsake asymmetry generalized):** *juice may make the world crueler, never kinder; gear touches the world-clocks in neither direction* — a crueler world strengthens the governor's guarantee, so it's always legal. Info-hazard authoring examples (re-based 2026-08-17 to the leak model): **leak +N** ✓ (rhythm, contestable by routing) · **leak twice per room** ✓ (tempo attack) · **sales are louder** ✓ (matchup hazard vs looter lines) · **info from fights only** ✓ (source restriction, reroutes the run) · a hidden leak ✗ (violates the preview law) · flat "-% info gained" ✗ (poverty, not texture — reshape or reject). **The threshold discriminator (2026-08-06, refined same day):** a numeric hazard is texture iff it *moves decision thresholds sharply* (boss +1 base reshapes every anti puzzle); a flat scalar moves lines only *diffusely* (below salience — players read it as boring, not as nothing). Opt-in cures resentment, not boredom, and elected taxes become the dominant null pick (Hades meta). **But taxes have real jobs — as infrastructure, never flavor** (owner's push-back, Hades 2 evidence): they are the only *build-independent* difficulty currency (calibration rungs keeping an elected ladder commensurable across builds — textures price wildly differently per build), they provide *resolution* (continuous rungs between discrete texture lumps), and the null pick is the *valve* that keeps every textured hazard truly voluntary. Ruling: our hazard menu is a spine of textures; flat rungs enter only if a juice *ladder* emerges (e.g. standing bounties keyed to juice level) that needs smooth build-independent pricing. Guard: hazard stacks must never make the threshold practically unreachable for the build that elected them (a juiced run locked out of the climax it paid to enrich = the §7.5 tripwire's shape; sim prices combos against boss-reach at skilled play). Ordering is the fog law again: consent shapes the *menu you haven't seen*; the offers then arrive fully visible. Hazard election is also the **curse law's election mechanism made mechanical** (§8.5: afflictions arrive only from elected risks — an unconsented hazard type simply never spawns). **Rerolls:** the first batch of three voyages is free; rerolling the batch costs currency (⚑ which currency — lean: the ceremony-token family at a cheaper price point, unifying "tokens buy the percentile" across every draw; §8.6.9). **The dock swap (owner ruling 2026-08-06):** after picking the voyage, before departing, the player may swap **exactly one** worn gear piece ("installing time" — there's only time to fit one). The swap is *informed* — the contract card is already known — and capped at one on purpose: free re-outfitting would be a per-run optimization ritual (§7.4: a dominant-answer chore); one install keeps the standing loadout strategic and the dock decision real. The molten slot is not swappable (it *is* the voyage). **The full dock ritual:** declare slot (item goes molten) → elect hazards → three offers (free; paid rerolls) → pick → one install → depart. The dock is a couch-mode destination screen (§8.5 preset precedent) — density is legal here; the run is not. Note the echo: the voyage-start is a combat turn at run scale — see the deal → one move → commit. In-run elite rooms adjust the dial from the picked voyage's base setting; the corpse-dossier funds whichever deeper voyage is picked (the boss gives up leads on the powers below).

**Descent (floors — specced 2026-08-06).** Floors are the **tier bands** (common → magic → rare → keystone-grade, ~4, matching the catalog ladder; §1.4's "one dungeon" = one floor, descent chains floors into one run — still one extracted item per run at any depth). **Entry floor is set by the stake's tier** (veterans skip the shallows by investment, not by menu). After killing a floor's boss the player may **extract or pick among three deeper voyages** (the voyage frontier, above). Descending does five things: a **fresh hunt** (the pool resets to the boss's dossier — the corpse gives up its master, scaled by boss tier; the leak restarts shallow but grows faster per depth — the governor tightens); a **richer pool** (higher-tier mods drop denser — *eligibility unchanged*, see window); a **harder war** (same roster rescaled, early on); a **raised wager** (below); **another ceremony**. HP and the vessel carry down; attrition is the depth limiter.

- **Carried, not banked.** The crafted item rides in your pack, not your vault: safe at **every voluntary exit** — extract with it anytime, and at every deeper ceremony it stands as the **standing option beside the new pairs** (outcome = max(item, new draw): descent can never worsen your item while you live) — but **death forfeits it** with the vessel (§1.4: it banks only when you leave; per the bounded-loss law the forfeit is only ever the voyage's *additions* — a staked base reverts home unimproved). The descend-or-extract moment is the game's signature wager: a finished certainty plus your remaining HP against a deeper draw whose worst *surviving* case is the certainty itself.
- **The eligibility window (two-sided).** Extraction eligibility = **[boss tier, stake tier]**: the stake sets the *ceiling* (mods above your warrant can't be kept — visible as a lock glyph **at the drop**, never discovered at the ceremony), and **a boss won't stoop below its own tier** (mods under it leave the draft — deep ceremonies self-curate; the vessel's early commons stop polluting deep draws). Ineligible mods are **excluded from the draft entirely** (fate never offers a pair you can't take), stay live all run (§8.1 field-testing — the demo effect: wield what your stake isn't worthy of, and want a better stake), and remain **sell-fodder**. The window is **shown before every decision that moves either wall** (descent, elite-room dial picks). Window closed = the boss offers nothing — the tourism rung, legible in advance. *Pigeonhole guarantees presence among eligibles only; the window is absolute.* The crafted item bypasses the window (items are items; the window judges mods).
- **The ratchet (⚑ owner confirm, presumed-operative).** Your **newest craft is the stake for the floor below** — a strong floor-N craft re-keys the ceiling for floor N+1. Depth of extraction comes only through crafting; descent never breaches the gate, it re-keys it. Soft depth cap emerges with no rule: one honest rung past your best craft, then the pool outruns your warrant and the trip is tourism at mortal prices.

**Introduction schedule (teaching doctrine — canonical 2026-08-06).** Total system count is large; **teaching load at first contact must not be.** The spine — *rooms → info → boss → ceremony* — is all run #1 teaches: info reads as "a score you need to reach the boss before it leaks away," tier-0 stakes make the window invisible, first ceremonies are token-free ("pick one of three pairs"). Everything else — blood, mod-selling, tier rooms, curses, cleansing, descent — is **broker services and room types, i.e. content, not architecture**: each enters the spawn pool only after the player has met its prerequisites across runs (Hades/StS drip model). The compression devices are load-bearing: **one grammar** (pick-1-of-3 is the frontier, the shop, the ceremony, the boss prize), **one alphabet** (glyph + pips + ×N reads marks, statuses, and curses), and **the fiction teaches** (rules a player would guess from the theme cost no budget). This schedule doubles as the epoch-2 experiment schedule: playtest the spine bare before any organ ships (§12.4 compound-novelty debt).

### 8.5 Gear, beads, and the preset tree (canonical 2026-07-15 — supersedes the 07-02 specialty-tree draft; see design-history note in §8.6)

**Core objects.** A **node ("bead")** is a named effect from a specialty catalog (first drafted catalog: crit — `docs/crit-tree-draft.md`). Notation: `Name≤m` = an owned bead with **max-charge ceiling m**; `Name@c` = that bead slotted at **chosen charge c ≤ m**. A **gear piece grants at most two beads** ("two dimensions"); a bead's ceiling is the gear's quality axis. Gear persists (§1.4). *(Open: whether gear also carries one conventional effect-mod — a "soul slot" — beside its beads.)*

**The preset (plan).** Between runs — couch-mode, no time pressure — the player strings owned beads in **any order** at chosen charges. The plan persists as knowledge; **activation is run-scoped**. In-run, **each cleared room advances the string by one room of charge**; a bead lights when its charge is paid, so arrival = prefix sum. Charge is one player-facing number doing four jobs: cost, power scaling, awakening time, and (via ceilings) the gear chase.

**Laws (all load-bearing):**
- **Free order** — the player composes their own power curve (early spike vs late ramp); the tuple *is* the curve.
- **Vesting floor** — beads at charge ≥3 cannot light before ~room 4 (first-pass), regardless of composition. Guaranteed power is priced in schedule; banked gear being the real floor is why cheap early keystones must be impossible.
- **Discovery-gating** — only nodes encountered at least once (any run's offers) are plannable; unmet nodes render as silhouettes. First contact is always discovery; the plan guarantees only *re*-acquisition.
- **Collision-skip** — a preset node acquired mid-run via offers is skipped by the string; everything after arrives earlier. Luck pays in tempo.
- **Stacking law** — copies of a node stack in **frequency/coverage, never magnitude**; charge scales one instance. Every node is authored *at the stack* (simmed at 1/3/6 copies) and per-node charge curves are sim-gated (§5.3 discipline: nothing goes multiplicative). **Breadth directive (owner ruling 2026-08-06 — the HP highest-wins pattern generalized):** *within a name, no compounding; across names, contribution.* When an axis should be pushable further, never let copies compound — **author another distinct source** (different name, shape, condition) feeding the same axis via the boost layer. Every axis's ceiling = sum of best-of-each-distinct-source: an authored number, forever steerable. Stacking an effect then *forces* build diversity (a clock + a proc + a conditional + a keystone are four play patterns, not four xeroxes). **The 123456 principle (owner, same day — the feel-rationale):** an optimal build must read as a *composition*, never a *count* — "stack 111111" is a forced meta (a shopping quantity, a receipt; guides converge, drops go binary), "123456 optimal" is a biography (which six, from what YOUR runs bestowed — the meta fragments into local answers). The laws construct this mathematically: within-name marginal value ~0 + cross-name additive makes the optimizer spread. The all-in fantasy survives where it's texture — six same-clocks = staggered drumfire (frequency), never magnitude.
- **Clock laws** — copies of clocked effects **auto-stagger** (phases distributed; "more often, never together"); ripe clocks **auto-fire** (no holding — banking a *resource* is economy, banking a *timing* is staging). Proc-vs-clock is a trial-count function: short fights want clocks, long fights want procs.
- **Closed verb set** — no new inputs, ever; all effect agency routes through existing gestures (e.g. mark contagion is "aiming" spelled in swap). Verb-reactions fire on **commit, never staging** (the rotate_heal law), with staged consequences ghost-previewed.
- **Exclusion graph** — mod-level mutual exclusions enforced on the item, un-bypassable by any sequencing.
- **Legendary cap** — catalogs run common/magic/rare/keystone; **legendary/relational effects never enter the tree** (offer-and-route-only chase).
- **Die primitive** — *if it generates value, it's a die.* Bonus dice (e.g. a crit mark's +1d4) are first-class, scope-tagged (`hand`/`bonus`), roll **at creation** (visible all planning phase — never at resolution), and cross-scope reach is **sold via bridge keystones, never ambient**. Synergy through the shared primitive: linear authoring, multiplicative build-space, exclusion graph polices intersections.
- **The token law (owner rulings 2026-08-05)** — *everything visible is a token at a position.* Marks and statuses unify into one type: **token = glyph (effect) + pips (value) + ×N (remaining duration)**, one per position, rendered in the corner grammar. Tokens **apply every round while alive**, consume 1 duration per round, and die three ways — expired, **overwritten (strict newest-wins, universal — same-type included; no merge, no exceptions)**, or consumed by an effect. **`×∞` is legal** (2026-08-06): infinite duration never ticks — such a token dies only by overwrite or consumption (first customer: Slime 2's doom marks, `docs/monster-book.md`). Every death fires a cause-tagged death trigger (`expired`/`overwritten`/`consumed`) — overwrite is dispel *and* an event, so the death economy compensates tramples. Consumption-on-use is retired (a mark is simply a duration-1 token). Procs roll at round start in full view — overwrites are information, never mid-decision rug-pulls. Duration *is* the persistence scope: tokens are round-counted and indifferent to fight boundaries (only duration-built tokens meaningfully cross — the garden build's payoff; Design ruling, owner may veto). Archetype triangle: **garden** (keep tokens alive), **churn** (indifferent), **sacrifice** (kill your own for value); the "procs avoid occupied positions" exception exists only as a purchasable keystone. Status capacity is **geometric** — the cap is the number of positions, never a rule.
- **The HP highest-wins law (owner ruling 2026-08-06)** — max-HP mods come in two types, **+X flat** and **X% increased**, and copies of each type **never stack: only the highest instance applies** (+40 and +20 = +40; same per the % pool; the two types combine with each other — order: (base + best flat) × (1 + best %)). Rationale: HP is the run's master clock (prices fights, blood, depth) — stackable HP buys time against every system at once; highest-wins keeps an HP mod a comfort, never a strategy, and caps the ceiling at two authored numbers. The rule also self-enforces the one-HP-piece instinct through economics (duplicates are dead beads — no pool exclusion needed). **UI rider (binding):** suppressed instances render visibly inert (grayed, "overridden by +40") — recognition over retrieval; a silently dead stat is a trap. **The forsake asymmetry (owner ruling, same day):** negative max-HP riders (species-1 price-tags on elected powers) are legal and **stack freely** — gains are capped, sacrifices are not ("room to forsake HP if you're really that ballsy"). Principled: stacked HP buys safety against every clock, forsaken HP sells it — the house caps your armor, never your bet. Glass builds are self-priced by the rest of the economy (blood costs, announced killers, the phylactery's natural customer). Generalizable to other pure-survivability scalars if they arise; ruled for HP now.
- **The speed-tag pipeline & same-name highest-wins law (owner rulings 2026-08-13; ordering re-based 2026-08-15 — speed supersedes slot order)** — three rulings, one package. **(1) Every mod carries an authored *speed* tag — an intrinsic field on the mod itself — and resolution applies mods in speed order.** Speed is a **closed vocabulary** of a few named values (⚑ count + names pending the naming gate, §8.6.15; lean 3–5, keyed to operation classes — set → add → multiply), rendered as a glyph on the mod so the player sees *when it interacts*. **Same-speed mods must commute (authoring law, ⚑ presumed-operative):** no tiebreak exists — resolution is order-independent within a speed, and acquisition order never matters. Rationale (owner, code-grounded): speed is *intrinsic* where slot position is *relational* — order derives fresh at every dispatch from the mods alone, with no lookup through the gear model and no bookkeeping on add/delete/prune/trade/swap; ordering stays data on content per the mod-target architecture. This retires 08-13's slot-order pipeline and with it the "which slot do I craft" ordering decision: **order is authored and read, never placed** — players read the curve at the draft (fast flats under a slow doubler), and no reorder verb exists at any scale (§7.4 holds). **(2) Same-name mods never stack: only the highest raw-magnitude instance is live**; different names all contribute, in speed order. Suppressed copies render visibly inert (the HP law's UI rider generalized — grayed, "overridden by X") and **still weight the extraction drum** (§8.1: suppression is about live effect, never ownership — deleting the loser would kill the duplicate curation verb). "Highest" is judged by **raw number, never computed contribution** (legibility; duplicates are near-dead weight under the breadth directive anyway). **Machine-comparability rider (Code flag 08-14):** "highest" requires a declared, comparable magnitude on the mod data — a canonical magnitude field or a per-family comparison rule; naming-gate at build. Rejected across the thread: old-wins (the upgrade trap — kills the "hunt better versions" chase), new-wins (the downgrade trap — forces a confirm ritual or mugs the player; newest-wins stays correct only on the *token board*, where overwrite is dispel — contested territory, not owned property), contribution-based resolution, and player reorder verbs. The HP highest-wins law above remains the within-type special case. **(3) Sources own grants, the host owns dispatch (canonized from Code 08-14):** mods live on their sources — innates, gear, boons, tree nodes; the sources are the between-runs memory. Run boot walks the sources and grants disposable copies into the dispatch host; events never poll scattered sources — aggregation flows inward once. The registry keeps suppressed same-name copies; dispatch derives both order (speed sort) and liveness (max magnitude per name) fresh each time — **store nothing, derive everything.** **Sim rider (Code lane, replaces 08-13's mod×slot table):** speed + magnitude become declared fields on mod data; sim implements the speed sort and prices order-sensitive mods per speed class.
- **The curse law (owner-directed 2026-08-06)** — *curses are never merchandise and never random loot; the price lives at the till, not in the pocket.* Investment (rooms, info, HP, forfeited power) is the whole price **most of the time**: possessions are clean — pure upside, no asterisk (loss aversion + hedonic adaptation make riding drawbacks read worse than their math; reward moments must stay rewards). Two legal curse species: (1) **price-tags** — the drawback half of an elected keystone-grade power (the PoE-keystone form: chosen with open eyes, the curse is the build prompt and the balance budget) — **never erasable alone**; exit = discard the whole power; (2) **afflictions** — standalone curses inflicted by *elected risks* (fate's marriage, trap rooms, failed gambles) — **always erasable for a price** (cleansing is broker stock, §8.4; the sting becomes a serviceable debt). Combat afflictions are **tokens** (they ride the token law: overwritable by your own procs — churn is naturally curse-resistant, sacrifice farms its own curse-deaths); run-level afflictions (economic — "the leak runs hotter") live on no position and answer only to payment. Elected-curse keystones stay rare on purpose — they exist because pure-upside evaluation collapses to "biggest number" at the top end; they are the endgame's decision supply.

**Progression = plan-space.** Ceilings bound charges, so the viable-schedule space grows with the stash — better gear buys *bolder compositions*, not bigger numbers (§4.4 horizontal-lean). The binding constraint migrates from poverty (few beads, short strings) to schedule (rooms bind; you can never awaken everything). Planning never trivializes, structurally. The endgame chase is assembly, not inflation — reframed 2026-08-06 under the breadth directive: hunt **better versions** (a higher-ceiling copy *replaces* yours) and **missing sources** (the distinct nodes on your axis you don't own yet), never xeroxes. *(Supersedes the July "six copies of one keystone" framing.)*

**Crafting verbs, re-derived:** **deepen** = raise a bead's ceiling · **widen** = add a gear's second bead · plus conventional offers per §8.1 (all pick-1-of-3-or-decline). Items still start blank (base carries a trivial implicit only); attempts-are-rooms; undo = opportunity cost. Anti-patterns carry over from 07-02 (conditions satisfiable by free re-sorting; unpriced heal/regen; blind-roll crafting) — with one repeal: *percentages are now legal where trial counts support them* (see regime note).

**Regime & epoch note.** Combat is moving to a lengthier, costlier fight regime. The **rooms↔rounds exchange rate is an undeclared load-bearing constant** (§8.6.1) — every number above is first-pass **epoch-2**, and all epoch-1 sim tables (the short-fight gauntlet: §5.3, §7.7 baselines, the 07-02 run-log analyses) are historical. Per §5.3's own precedent: don't mix the tables.

### 8.6 Open decisions (updated 2026-08-06)
1. **Rooms↔rounds exchange rate** — target rounds per fight. Gates every numeric decision in §8.5 and the crit catalog; declare before any tuning sim.
2. **⚑ P/S–bead reconciliation (owner confirm):** §8.1's synthesis reads a gear's two beads as its kept prefix + suffix (mods *are* nodes, classed by the arithmetic-vs-policy test). This resolves the old "soul slot" question (the suffix is the soul) — confirm or correct before Code models gear.
3. **Vessel tuning knobs (all sim/playtest-bound):** pruning scarcity (the cherry-picking guard); marriage-throttle strength vs token pricing; late-run encounter scaling against fat vessels (the difficulty curve now inherits the accumulation curve); the exit-emotion tripwire (§8.3 guard 4) as a named wave-3 checklist item.
4. **Specialty transforms' new home** — the machinery now lives on the **stake** (§8.1 anatomy: specialty skews/unlocks the offer pool); scope the actual skew tables when the second catalog is drafted.
5. **Crit-tree rulings** (see `docs/crit-tree-draft.md`): apply-twice semantics pin; Constellation's residual scarcity. *(Mark persistence resolved by the token law.)*
6. **Sealed banking (lean: yes)** and **live under-construction item (lean: yes)** — carried from 07-02.
7. **Boon/relic scoping** — deliberately still fuzzy (§12.2.9b).
8. **Info-economy pins (updated 2026-08-17 — pool model):** leak base + growth curve (per depth); sale-noise magnitude + the quieter-fencing mod's floor; dossier sizes (run-start seed, per-boss-tier descent grants) vs threshold X; blood-price scaling curve. Carried from 08-06: ⚑ **the ratchet** (newest craft stakes the floor below — presumed-operative, §8.4); floor count = tier bands ~4 (confirm against the final tier scheme); tier-dial bounds (±2/floor first-pass); dossier sizes (run-start seed and per-boss-tier descent grants) vs threshold X — all epoch-2 sim numbers; blood-price scaling curve; whether tokens function on *forced* (not just voluntary) plain extraction — lean yes, the guard wants control cheapest exactly there.
9. **Voyage-start (specced 2026-08-06, first-pass):** declare stake (= slot = voyage type = the emptied slot; staked item molten — owner ruling) → three voyage offers (varying in tier + seed) → pick. Named knobs: within-slot skew fine-tuning; tier/seed variance ranges per band; whether run-start offers can exceed the stake's band; hazard-type taxonomy + juice→reward curves; ⚑ reroll currency (lean: token family, cheap tier). ~~Starter-loadout watch-item~~ resolved 2026-08-06: §4.2 bootstrap — basic equipment in every slot from the start, outgrown fast. Owner may still iterate; Code should treat run setup as design-fluid.
10. **~~Parked TODO: parcel identity~~ RETIRED 2026-08-17** — the pool model has no parcels; the naming problem died with them. Original entry kept for the trail: **(2026-08-06.)** Lineage says fungible info breeds grind complaints, identity breeds attachment (`docs/design-lineage-2026-08-06.md` §1). **Bespoke boss-associated names rejected** (owner): a name implies a behavior — flavor-only naming teaches a lie (violates fiction-teaches), and per-boss strings are a content treadmill. Surviving candidate: a **closed vocabulary of lead types** (~5–8, reused across all bosses — tracks / witness / lair rumor…) where the type IS a small behavior (its decay profile: tracks fade fast, witnesses are big but fragile, rumors linger small) — expectations created *and met*, zero per-boss authoring. Evaluate after the spine playtest.
11. **Parked: phylactery-class revive (2026-08-06).** Player multi-life is banned at baseline (dilutes the master clock and the wager; bounded loss + short runs already do the mercy work; mirroring the boss break onto the player is a death spiral, not a symmetry). Legal shape defined, owner sympathetic ("so iconic for the genre"): a **Death-Defiance-style elected keystone** — survive death once per run, purchased, scarce, visible, likely curse-tagged (species 1) — answers the one remaining feel-bad (dying to your own gamble deep in a run; §7.5 no-total-losses). Queue when relics scope (§8.6.7).
12. **~~Idea ledger~~ GRADUATED (2026-08-07, same day): Lucky seeded the reroll tree — `docs/reroll-tree-draft.md` (catalog #3, the futures tree).** Original entry kept for the trail: **Lucky (owner):** a mod that **rolls twice and keeps the better result** (advantage). Prefix-class (die-scope), catalog-#2 (dice-shape) material. Notes for drafting: resolves at the roll seam with both rolls instance-logged (validator + REROLLED-reaction pin: does the discarded roll count as a reroll event?); result visible per the creation-roll law; distribution effect ≈ mean 3.5→4.47 with the low tail compressed — a *consistency* buy, not a max buy. **Dominance fix (owner's catch + ruling path, same day):** as same-target effects Max strictly dominates (Max+Lucky = Max) — so they split **temporally**: *Max operates on rolled values (surgical certainty about the known); Lucky operates on unrolled futures* — swap-gamble dice, planning-entry rerolls, reroll ops, bonus dice (die-primitive law; Max-on-bonus stays bridge-keystone territory). No shared target = no dominance; token-law overwrite adjudicates any residual collision visibly. Customers split: Lucky scales with roll *count* (gamble/proc/bonus-die builds), Max with precision needs. **Global luck-stat rejected same day** (diffuse tax-stat, does the player's arrangement job, collapses catalog #2, density-legibility risk); salvage forms: discrete Lucky effects, `Lucky ×1` tokens, and skew-*down* as curse/hazard texture.
13. **Parked: the gun-crew fiction (owner, 2026-08-07 — "with an art budget this thing would go hard"; postponed until one exists).** The full package, held together: dice = crew members, slots = stations at the artillery piece (load/fire/brace = base/mult/anti), commit = FIRE, the privateer hunt as the run's frame — and the P/S law gone diegetic (traits travel with the person, fixtures bolt to the station: the mod taxonomy readable from fiction alone). Mechanically ~free (nouns), but the owner wants it to land WITH visual identity, not before — so it waits as the **visual-upgrade path**: art budget → rendering mockup (three-stat crew cards in glyph grammar, ui-spec §8) → §2 rewrite + presentation pass. Deep-ancestry trail above holds the full case.
14. **Parked: broker contracts (mini-quests)** — behavioral bounties ("swap 5 times → 50 info @ shelf 2") rejected *at shops* (a merchant who hands you homework); the machinery keeps: count-gate Effect on existing rails, hot-money payout, commit-only counting, one-active-contract, room deadline — and it is the one proven fix for the verb-discovery problem (wave 1.5). Re-home later or drop.
15. **⚑ Speed vocabulary (re-pointed 2026-08-15, naming gate):** count + names of the closed speed set (§8.5 speed-tag pipeline; lean 3–5, keyed to operation classes — set → add → multiply), plus the glyph treatment (ui-spec lane). The four gear slots still want canonical *names* eventually (identity/fiction), but no longer carry mod order (superseded 08-15). Still queued: the first catalog with a genuinely order-sensitive mod pair is the test of whether the speed axis is visible to players at all.
16. **Idea ledger — the GREEN counter & the color-theme law (owner, 2026-08-15):** seat-conditional effects are legal content ("effects based on where they are"), rendered by the existing P/S corner grammar (die-bound = prefix travels, slot-bound = suffix furniture). First design: **evade-counter** — each hit your evasion deletes strikes back at your BASE value — **acquired, bound to the GREEN die** (prefix-class; the die *learns* it, innate identity stays §3.2's defaults). Gives the §5.1 ANTI/attrition identity its damage channel via §5.2.F's reserved hooks (on-evade / anti-that-deals-damage); seeds **catalog #5 — the defense/counter wing**. Emerging law: **element-conditioned families, one theme per color** — RED = fire (ignite), GREEN = riposte (counter), BLUE = fortune (Lucky) — the ui-spec color-linkage principle grown into a content-organizing rule; none of it waits on the ancestry mockup. **Machinery flag (Code):** counter hits are **resolver-side ledger construction** (ADR-002's law: effects touch ledger construction only) — the first effect class living inside `compute_outcome`; preview-exact by construction, but a real machinery step, flag before assuming counter content is cheap. **Sim:** price against the race line — evade is already the right flurry answer, damage on top risks default-turtle (§6.2 "situational, never dominant").
17. **Ledger — the tier-ladder convention (owner lean, 2026-08-16):** mods carry up to **6 tiers with pattern-authored breakpoints at 3 and 6** (tiers 1–2 scale numbers; **3 unlocks the mod's second behavior**; 4–5 scale it; **6 is the capstone rung**). One instance per name, highest-tier-wins (Code's arbitration, already built). Rationale: borrows constellation-style **goal legibility** (players navigate by breakpoints) while our acquisition strips the lottery (tiers advance by play; deterministic access per §4.4) — see `design-lineage-2026-08-16.md` §6. Convergence: the vesting floor already makes 3 special. ⚑ Pins: **band-vs-tier reconciliation** (floors/eligibility window judge the ~4 rarity bands — does the window cap the *band* a name belongs to or the *tier* extractable? lean: window judges band, tier is the internal ladder); **⚑ tiers vs bead-charge ceilings** (`Name≤m` is a second per-name ladder — unify or justify two, before Code models gear); sim the 2→3 and 5→6 cliffs (§7.8 volatility).
18. **Ledger — the dice-distribution grammar (owner + Design, 2026-08-16):** exotic face-lists are legal (BLUE's Lucky is already non-uniform; §5.2.A reserved "weighted/loaded dice"). Laws: the **face-list is the always-inspectable display** (dice literacy — a die is read by its faces; Dicey Dungeons/Slice & Dice precedent); the preview shifts from interval to a **scenario pair** when multimodal ("5 **or** 30", never "5~30" — a range implying a middle that can't happen brushes §3.4; ring shows two ticks, ui-spec flag); the **two-cluster law is enforced structurally, not editorially** — procedural dice roll *grammar parameters* (floor value, spike value, spike count), and face-upgrades are a **closed set of cluster verbs** (raise-the-floor / sharpen-the-spike / widen-the-spike / steady / consolidate), so every reachable die stays two-cluster by induction (§8.5 closed-verb law applied to faces). Optional forge hook: raw pickups may carry ±1 jitter with **consolidate** as the polish verb — legibility as a crafted property (§7.4 playtest guard on pre-polish dice).
19. **Ledger — the None tree seed (owner probe, 2026-08-16; catalog #6, the void/denial wing):** `none` as a placeable token family — **the identity element of the token algebra**, four jobs on existing rules: **erase** (newest-wins overwrite = pure dispel), **ward** (a duration-None occupies, absorbing the next trample), **cleanse** (overwrite your own affliction), **corpse** (cheapest cause-tagged death body). Completes the archetype triangle's missing corner (control/denial). ⚑ Pins: dispel pricing vs §6.3's claim-is-the-price economy (None dispels without claiming — must be cheaper/weaker than real tokens; sim vs Slime 2's window); broker cleansing prices assume the build exists; death-economy inflation guard (zero-value corpses feeding sacrifice payloads); **Code: sentinel-vs-content** (empty cell = null ≠ None token = occupied-by-blank — board/validator must distinguish); player-facing name (naming gate: Void / Blank / Null…).

*Design history (retired this sprint, kept for the trail): the room-tax recovery model (punished ambition in certain-cost currency — §7.5 violation); the keystone-terminal law (superseded: charge cost + vesting floor price certainty better); the tier=rarity=cost unification and the lattice/blank-transit model (superseded by the bead-bag + charge model — the jobs survived, the scaffolding didn't).*

*Deep ancestry — **ACTIVATED 2026-08-16** (the §2 pivot note is the ruling: three hunter characters front the game; the rendering mockup remains the gate for their on-board form). Original trail (owner, recorded 2026-08-06; mechanics recalled 2026-08-07): before the dice, this game was a **TTRPG character-formation battler** — each character had base×mult offense **skewed toward one stat**, a **boost** adding a stat amount by color, and an **anti** role negating enemy amounts. Map it: base, mult, element, anti — **the compression removed no mechanics; it removed the character and redistributed the stats to slots** (rich entities arranged loosely → thin entities arranged tightly). And being a TTRPG, the characters *rolled* — the true ancestor is characters **carrying** rolls, i.e. named dice. Cause of death (owner): "three texts on one character" — a **rendering wall, not a design verdict**. That wall may no longer exist: the token glyph alphabet (symbol + pips + ×N, corner grammar, 3-glyph readability budget — ui-spec §5.1) was built, for unrelated reasons, to carry exactly three channels per entity at phone size. **Reopened question (2026-08-07, owner's second thoughts — rested, not late-night):** re-attach the character sheet to the die? The test is a RENDERING mockup, not a structure pivot — one screen, three-stat character cards in glyph grammar, ui-spec §8 checklist (UI/Code lane; an afternoon). If it reads, rich entities open additively — variance engine, previews, tokens, and all of §8 untouched. If not, the compression was correct and stands. **Art-budget rider (owner, 2026-08-07):** any character layer is built from what's already cheap — name, color, glyphs, stat-skew, behavior — never portraits or skill animations (the TTRPG proves it: tabletop characters were names, numbers, and deeds; behavior IS characterization — Slime 2 has more personality than a portrait would buy). The wireframe-neon abstraction is identity, not apology (Tempest/Rez/Geometry Wars lineage) — the character question lives inside that style, never against it.*

---

## 9. Controls & UX

### 9.1 Layout
This section keeps only the laws; the canonical combat-screen layout (canvas, safe insets, thumb line, zone bands, tray cluster) is `docs/ui-spec.md` §1/§3.
- **Portrait, one-handed.** Enemy + telegraph up top for reading; the tray cluster at the bottom for doing (ui-spec §3).
- **Primary verbs:** drag a dice onto another = swap; flick the knob = rotate; Confirm/Cancel flank the knob. Nothing else is required to play a round (ui-spec §5).
- **One commit.** Moves are staged first, committed explicitly; swap's reroll fires on commit. Undo exists *before* commit only. Principle: minimize *irreversible* steps, not steps (ui-spec §5).
- **One level deep, everywhere.** No menu ever contains a menu; no screen during play is ever more than one tap away from the combat view, and one tap returns. Anything that needs a second level of navigation is either overbuilt or belongs on the combat screen itself. (This instinct predates the UI remake and quietly drove it; precedent: Clash Royale's UX holds the same line.)

### 9.2 Readability
Pointers only — each rule's canonical home is named (Design's 06-12 flag: this section used to restate them).
- One element = one hue, everywhere it appears: the rule is §3.3 (defense modes), hue ownership §10.1, palette + exclusivity ui-spec §6 (which adds: player-facing text never names a color).
- The UI does the arithmetic, the player only decides: doctrine §7.4, pillar corollary §1.2; rendered per ui-spec §2 T1 (exact previews — deal on the knob, take at the player HP line, kill threshold in the strip).
- The next-pattern lookahead reads recognition-first — *what it demands*, not raw numbers: canonical in §6.1; presentation in ui-spec §2 T4.

### 9.3 Accessibility
- Color is never the *only* signal: each anti color also carries an icon (e.g., RED = shield/armor, GREEN = dodge/stutter, BLUE = crack/strip) for colorblind players, since the anti-slot color carries critical meaning.
- Left-handed mirror mode.
- Adjustable bloom/flash intensity for photosensitivity, without hiding gameplay information.

---

## 10. Art, Audio & Feedback

### 10.1 Visual direction
Neon-emissive on dark backdrops, exploiting cheap-but-premium glow. The space-pirate-vs-galaxy fiction justifies dramatic lighting, ship interiors, and alien fleets. Each dimension and defense color owns a hue and that hue is used everywhere it appears.

### 10.2 Game feel
The dopamine pillar is delivered in the **resolve** step. A correct read should produce an immediate, unmistakable success beat: screen-reactive flash in the winning color, satisfying impact on each Repeat hit, an escalating audio sting for big multipliers, and clean "you won this exchange" framing *before* any numbers need parsing. Overkills and perfect reads get extra celebration.

### 10.3 Audio
Synthwave / darksynth bed that intensifies with combat momentum; distinct, color-mapped SFX per defense type; a recognizable "split" sound when energy is released each round.

---

## 11. Technical & Production Notes

- **Engine:** **Godot 4.6** (already the project engine). Combat runs on a `CombatState` FSM with global signals; rolls live on the `CurrentRoll` autoload.
- **Architecture:** Resolution is already deterministic — `anti_operator()` then symmetric `base × mult` attacks. Keep it a pure function of the committed roll + monster pattern so fights stay reproducible for testing. Note the current `swap()` re-rolls a die: keep that intentional and documented, not incidental.
- **Content pipeline:** Enemies, equipment, relics, and penalties are **data-defined** (tables/ScriptableObjects) so designers can tune and add content without code.
- **Build target:** 60fps on mid-range phones; portrait only at launch.
- **Live concerns:** seeded daily/weekly challenge dungeons reuse the endgame penalty system for retention at low content cost.

### 11.1 Prototype scope (vertical slice)
Smallest build that proves the fun (most of this already exists):
1. The round loop: 3 dice (RED/GREEN/BLUE), rotate + swap, all three anti-slot defense modes. **(built)**
2. Enemy **rounds** that demand different anti reads — a **Heavy** round (low anti → GREEN), a **Flurry** round (low anti → RED), a **Guarded** round (BLUE strip), and a **Spike** burst — strung into rotations, not stamped on whole monsters (§6.2). **(built — roster: alligator / ghost / alien / slime each teaching one read per §6.2; slimeboss still placeholder)**
3. Live projected-outcome UI: the result of the current arrangement *and* the swap-reroll gamble, surfaced clearly. **(built — `compute_outcome` pure resolver + the announce.gd preview/hover readout + the one-step next-pattern lookahead label)**
4. The key test: with no equipment, is each turn still a real decision, or is the optimum obvious? If it's obvious, the loop needs more (more dice/slots, or a sharper reroll gamble) **before** building content on top. **(gating question — pending wave-2 playtest)**

---

## 12. Open Questions / To Decide

Consolidated tracker of everything still unresolved, grouped by *what kind of answer it needs*. Settled topics (telegraphs, one-action-per-turn, swap-reroll, no-pass-default, lookahead, HP economy, gamble shapes) are not listed.

### 12.1 Must be answered by prototype / playtest (not by discussion)
1. **Base-loop depth before gear — the #1 risk.** Does 3 dice × 3 slots stay a real decision un-geared? Everything rests on this; see §5.1. If the un-geared optimum is obvious, fix the loop before stacking content.
2. **Fatigue, measured.** Watch the *pause rhythm* in playtests — most turns snapped, occasional long deliberations = healthy; a long stare every turn = decision paralysis (too much un-offloaded computation or too many max-intensity fights back-to-back).
3. **"All-in feels passive?"** Does waiting for a lethal roll feel like agency or like waiting on RNG? The swap-reroll dig is the intended antidote — verify it actually feels that way.

### 12.2 Design decisions not yet made
4. **WHITE element.** Still undefined and half-wired into the code's action enum. Give it a role (wild die? novel anti_type? meta-resource?) or cut it.
5. **Meta-progression strength:** horizontal (more options) vs. vertical (raw power). Current lean: mostly horizontal, to protect the strategy layer. Confirm.
6. **Per-dimension soft caps:** needed to prevent one-stat degeneracy, or do enemy archetypes self-correct it?
7. **Monetization:** premium, cosmetic-only, or battle-pass over challenge dungeons? Must not touch the strategy layer.
8. **Hand economy / persistence:** values re-roll fully each round and only color/slot *layout* persists (as built). Confirm that's intended; decide whether gear ever changes it (e.g., lock a die, add a 4th).
9. **Run length & session unit — RESOLVED (§1.4, 2026-07-02):** session unit = one map (~2–3 min); run unit = one dungeon (~6 maps, one crafting session). Remaining work is build-side: mid-run save/resume at map boundaries.
9b. **Relic/boon scoping (new, 2026-07-02):** under the §1.4 structure, do relics/boons evaporate at extraction (run-scoped) or bank like gear? Run-scoped is the lean default (§4.1); banked relics would need their own slot economy. *Currency is resolved: never banked (§8.4).* Boons/relics deliberately left fuzzy for now.

### 12.3 Tuning numbers to pin down
10. **"+1 base" effective cost** scales by the boss's mult (`base × mult`); state the real per-round number, not the raw modifier (§7.5).
11. **"Doubled" vs. "guaranteed" legendary** on difficulty-cost events — decide which; they justify very different costs (§7.5).
12. **base × mult balancing curve.** Multiplicative damage is a tuning minefield as numbers grow (+1 swings hugely at low values, trivially at high). Decide how/whether numbers inflate, and keep the UI doing all arithmetic if they do.
13. **Crafting-run economy (repointed 2026-07-02):** now lives in §8.6.1 (perfection curve = tier ladder × tree size) and §8.5's rarity×tier mechanism. The old concern stands in updated form: penalty stacks must buy offer quality without becoming a grind wall, and campaign difficulty-events (§7.5), if the campaign ships, stay milder than stacked juice so the two don't flatten into each other.

### 12.4 Strategic concerns
14. **Market thesis — RESOLVED, reframed (§1.1/§1.3).** Not "games are shallow" but "deep mobile games are bottlenecked by interfaces built for other inputs; touch excels at direct manipulation, so we make the deep interaction the drag gesture." The thesis now *depends on* item 15 below.
15. **The gear-loop UX is the make-or-break, and is currently unsolved (acknowledged).** Pillar 7 demands the build/equip/test/compare loop be as tactile and friction-free as combat — drag gear in, instantly see its effect on the dice, drag it out. The cumbersome ARPG gear-management loop is precisely what the positioning promises to beat, so a menu-slog here collapses the whole pitch. **This is the highest-leverage unsolved design+UX problem in the project.** (Wants its own design pass — say the word.) *Update 2026-07-02: §8's crafting run gives this concrete shape — the gear loop is now a 2–3-way component pick per map (drag-native, §8.1) plus one A-vs-B compare at banking, and §8.1's no-inventory corollary deletes the ARPG stash surface outright. Far smaller problem than the ARPG gear-management loop this entry originally feared; still wants its design pass.*
16. **Differentiation — conceptually RESOLVED, pending validation.** Three distinct, honest axes: (a) the combat *knot* — color-coupled defense is a combat fingerprint no genre leader has; (b) touch-native depth (the drag is the deep act); (c) one-handed / portrait, unlocking usage contexts landscape games can't serve. The "why this not that" has real substance. **Contingent on item 1 (base-loop must actually have legs) and item 15 (one-handed/touch promise must survive into the gear & menu screens)** — same unknowns, different hat. Marketing articulation deferred.
17. **Theme cohesion — RESOLVED (§2).** Bridged: *manipulating space-time **is** how you raid* (tear a portal, board the ship, pull back). The mechanic, the fantasy, and the art budget collapse into one act, and the symmetric combat lets a single portal-raid animation serve both player and monster attacks. Remaining work is execution-only: vary the animation's *reading* by outcome to beat repetition (also serves as combat feedback).

18. **Audience / posture — INTENT SET: snackable-deep (not a contradiction).** "Snackable" (short, interruptible, low-friction, one-touch) and "brain-heavy" (deep per-decision) are *different axes*, not opposites. Depth only breaks snackable when it adds **hidden state to hold in your head** or **arithmetic to do in your head** — both already deleted by full information + deterministic resolution + UI-does-the-math (§3.4, §7.4, §9.2). So depth here is *transparent*, not taxing. Precedent that this quadrant exists: **Into the Breach** (deterministic, perfect-information, short tactical puzzles; shipped on mobile) and, more loosely, Marvel Snap. The open question is therefore **not** "can they coexist" (they can) but the **two risks that decide whether we land it**:
    - (a) **The onboarding cliff.** Snackable-deep games play easy turn-to-turn but have a steep *first-session* comprehension cost — the color-coupling knot (§3.5) is a lot to load up front. Treat the first ~10 minutes as a *designed artifact*, not a tutorial afterthought (§7.1).
    - (b) **Intensity density.** Snackable survives only if *most* turns are light with knots as visible, opt-in spikes (§7.4). If tuning drifts so every fight is a max-depth puzzle, it stops being snackable even if no single turn got harder. Watch the **density** of hard turns, not their peak difficulty.

    Both are measurable in playtest (pause-rhythm, §12.1.2). This is the ambitious-but-deliberate landing spot; it depends on the same unknowns as items 1 (base-loop legs) and 15 (gear loop staying tactile).

### 12.5 Content work queued (drafts I can produce on request)
19. **Early monster patterns engineered to force color-conflict dilemmas** — the thing that keeps the small loop tense.
20. **Encounter intensity-pacing map** — which fights are brain-rest vs. spikes, per dungeon.

---

## 13. Glossary

- **Slot / action** — one of BASE (위력, damage per hit), MULT (반복, number of hits), ANTI (수비, defense); the three things a die's value can feed.
- **Dice** — three per player, each a fixed color with its own value range re-rolled each round (§3.2 identities: RED 2–4 steady, GREEN 1–6 wild, BLUE 1–4 Lucky ×1).
- **anti_type** — what your ANTI reduces on the enemy, set by the *color* of the die in the ANTI slot: RED→their base (armor), GREEN→their mult (evasion), BLUE→their anti (strip/setup).
- **Rotate / Swap** — the two verbs; both move dice, slots never move (§3.2). Rotate shifts the dice row one column step (no re-roll); Swap exchanges two dice and **re-rolls the picked-up die**.
- **Pattern** — a monster's `[base, mult, anti, anti_type]`; monsters cycle a fixed, fully-visible list of these.
- **Act** — a campaign chapter; ~6 total, each with 3 dungeons.
- **Dungeon** — a 3-floor unit ending in elite + boss; awards one equipment.
- **Slot** — an equipment mount; expands at Acts 2/4/6.
- **Interstellar dungeon** — endgame, self-scaling content where penalties buy higher reward odds.
- **Relic** — a slotless run-long passive modifier.

---

*End of v0.1. This document reconstructs the original pitch and extends it into a full first-pass design. Every concrete number is a starting point for playtesting, not a commitment.*

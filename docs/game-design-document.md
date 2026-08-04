# Project Drag N Drop — Game Design Document

> **Status:** Working draft (v0.1) reconstructed and expanded from the original pitch deck.
> **Genre:** Single-player mobile roguelite / tactical puzzle combat.
> **Platform:** Mobile (portrait, one-handed), touch-first.
> **Logline:** Split space-time into three dimensions and drag-and-drop energy to out-think monsters in a neon-lit war of space pirates.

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
3. **The stake is the item under construction, not your build.** Die mid-run → the unfinished item is forfeit; extract or clear → it banks. Banked gear is never at risk. HP is the run's clock (§7.4).
4. **Session unit = one map (~2–3 min); run unit = one dungeon (~6 maps).** A run is a meal eaten in snacks — interruptible at map boundaries (mid-run save/resume is therefore a build requirement, §12.2.9).
5. The §7 campaign is a **deferred onboarding wrapper** — a maybe, not a commitment. The §8 crafting run is the game being built and tested.

Store shelves will still tag this "roguelite," and that's fine — the tag lacks the resolution to express "the build never resets." This section exists so that no designer, document, or future session builds for the wrong genre again.

---

## 2. Core Fantasy & Tone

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
- a **value 1–6** that is **re-rolled fresh every round**.

There are **three action slots** — **BASE** (damage per hit), **MULT** (number of hits), **ANTI** (defense). Each round, every die sits in one slot, and the die's *value* feeds that slot. The whole game is deciding which value goes where, using two verbs:

- **Rotate** — shifts the whole dice row one column step (left or right); the action slots stay fixed. This is how you choose which of your three values becomes damage, hit-count, or defense. Rotate is the *safe* verb: it rearranges what you already have, nothing re-rolls.
- **Swap — exchanges two dice's positions AND re-rolls the die you picked up.** This is a signature mechanic, not a side effect: swap is the *risky* verb. It is the player's only tool to **dig** for a better roll — trade a known value you don't like for a fresh random one, at the cost of disturbing your arrangement. The push-your-luck of "settle for this turn or gamble for a better one" is a core source of tension and must be taught and surfaced explicitly in the UI (e.g., show that a swap will re-roll, and which die). Never let it read as a hidden or accidental behavior.

**State model (precise).** The board is two rows over three **columns** (positions 0–2):

- **Action row** — the labels **BASE / MULT / ANTI**, one per column, each used exactly once. **Fixed furniture: slot order never changes at runtime** (BASE left, MULT middle, ANTI right — position is meaning; canonical statement in `docs/ui-spec.md` §4–5).
- **Dice row** — the three dice, one per column. Each die has a **fixed color** (RED / GREEN / BLUE) and a **value 1–6** re-rolled at the start of every round. Dice are the only things that move.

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
- **HP** — the run's clock: persists across the run's maps with scarce healing inside (§7.4), refilled between runs. Hitting 0 ends the run and forfeits the item under construction (§1.4); banked gear is untouched.
- **Energy pool / dice count** — the size and quality of the hand drawn each round; grows with gear.
- **Equipment loadout** — banked items installed in equipment slots (§4.2); persistent, never at risk (§1.4).
- **Relics / passives** — effects collected mid-run from events and bosses (§4.3). *Scoping under the new structure — run-scoped (evaporate at extraction) vs. banked like gear — is an open call (§12.2).*

### 4.2 Equipment & slots
- Completing a dungeon awards **one piece of equipment of the player's choice** from that dungeon's reward pool.
- The player has a limited number of **equipment slots**. Builds are defined by which equipment occupies those slots.
- **Slots expand at Acts 2, 4, and 6:** completing a dungeon in those acts grants an **additional equipment slot**, widening the build over the run.

Equipment categories (proposed):
- **Dice modifiers** — change the hand: more dice, higher-value dice, recurring colors.
- **Track modifiers** — change how a dimension behaves: position-based bonuses, conversion (excess Power → Repeat), caps raised.
- **Defense tech** — new color behaviors, dual-color dice, retained defense across rounds.
- **Triggered effects** — on-kill, on-overkill, on-first-die, on-perfect-read payoffs that reward precise play.

### 4.3 Relics / passives
Smaller run-long modifiers found via events and elite/boss kills. Unlike equipment, relics don't take slots; they tilt the math (e.g., "+1 to the first Magenta die placed each round," "overkill damage carries to the next monster"). Relics are the texture that makes two runs of the same act feel different.

### 4.4 Meta-progression (cross-run)
Between runs, the player spends a soft currency (salvage / "prize" from the privateer fiction) on:
- Unlocking new equipment and relics into the run pools.
- Starting-loadout options and difficulty modifiers.
- Cosmetic neon palettes for ship and UI.

*Open question — see §12:* how strong meta-progression should be. The design leans toward **mostly horizontal** (more options) over **vertical** (raw power) to protect the strategy pillar.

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

**Monsters defend only — strip is a player-only mode.** A monster's `anti_type` is always **BASE (armor)** or **MULT (evasion)**, never **ANTI (strip)**. Monsters reduce your damage or your hit-count; they never strip your anti. Two reasons: it keeps **anti-vs-anti** ordering weirdness out of resolution (`anti_operator()` applies the player's reduction before the monster's, so a mutual strip would be order-dependent and unintuitive), and it makes tearing open the enemy's guard part of the *player's* identity. Min-floors are `[1,1,0,0]` on both sides; the player's anti-floor of 0 is now just defensive cleanliness, since nothing ever strips the player.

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

### 6.3 Elites & bosses
Elites and bosses are distinguished by **more demanding rotations** (§6.1) — longer or nastier sequences of threat shapes, tighter spikes, and adaptive tricks (e.g., a boss that punishes the player's *most-used* color, forcing you off autopilot) — **not merely bigger fixed numbers.** A boss that just has huge static stats is a stat check; a boss with a vicious *rotation* is a fight. They gate progress (§7.2) and drop the best rewards.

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
- **HP resets to full between dungeons.** Tension is per-dungeon; one bad early fight can't doom the whole run. (This is what makes the long ~6-act campaign survivable under scarce in-dungeon healing.)

**The cardinal rule — never peak both stresses at once.** The genuinely miserable state is a hard puzzle fight *while* at low HP with no heal in sight. Place easy fights and relief events so the player is rarely maxed on both axes for long. In playtesting, watch the *stacking*, not the average.

**Computation load vs. decision load.** Two kinds of mental effort, only one of which is the enemy:
- *Computation* (arithmetic, simulating outcomes) is pure tax — exhausting and unfun. **Offload it ruthlessly to the UI:** live outcome previews for every candidate action, results shown before commit, damage-after-reduction rendered for the player. If the player ever multiplies in their head, fatigue is leaking. Corollary: **keep numbers small** (values 1–6, HP in low tens) so `base × mult` stays glanceable; once gear inflates numbers, the UI must do *all* the arithmetic.
- *Decision* (weighing a real tradeoff — armor-and-survive vs. strip-and-gamble) is the actual game. Spend the player's whole mental budget here.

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

A run is a single crafting session: **the journey to one piece of gear.** At run start the player makes a **loose target declaration** — the base / slot being crafted, never a full spec (early players don't yet know what to want, and per §7.9 the game states facts and never recommends targets). The run is a chain of **~6 short maps** (one combat encounter each, ~2–3 min; numbers are first-pass per the doc header). Each cleared map adds a component to the item **visibly, on screen** — the item assembling across the run *is* the reward arc, peak-ending at the bank. You choose the maps ("a series of random maps that you choose"): routing is the macro decision layer above combat.

### 8.1 The vessel (acquisition model, revised 2026-08-05 — supersedes the pick-and-assemble draft of 07-02)
The player raids with **four gear slots, one deliberately empty: the vessel.** Every mod found in the run can come aboard the vessel, where it is **live immediately** — the vessel compounds all run and is temporarily the strongest slot the player will ever have. Every find is therefore a **field test**: you play with everything you take before you ever decide what to keep. The run's product is still one piece of gear (§1.4) — but it is made by **overgrowth and pruning**, not piece-by-piece assembly: the vessel swells past any legal item, and extraction sculpts the real piece out of the block (§8.3).

**Mods are typed: prefix and suffix.** The classifier is operational, not thematic: *if the sim can price it with arithmetic alone (stack-scalable, damage-integral), it is a prefix; if its value depends on how you play (behavior, timing, policy-sensitive), it is a suffix.* Prefix = the number; suffix = the personality. The **prefix pool is sim-watched** (all raw power lives in one slot — §5.3 discipline has an address); the **suffix pool is playtest-watched** (utility is valued by telemetry and humans, not integrals). A finished gear piece carries **one of each** — every item is a punch plus a personality, and the two-bead law of §8.5 is hereby typed: a gear's two beads are its kept prefix and suffix *(Design synthesis — ⚑ owner confirm)*.

**Drum dynamics — every pickup is three decisions at once.** Because extraction drafts from the vessel (§8.3), accepting a find adds live power now **and** a ticket to your own lottery drum: greed dilutes the draft, discipline concentrates it. The levers: **refuse** (purity, at the price of a weaker raid), **duplicate** (copies weight the drum toward a target), **pigeonhole** (carry ≤3 of a type and all of them are guaranteed to surface at the ceremony), and the Hades-class curation verbs — **prune** (delete a find mid-run: purifies the drum but forfeits its live power for the rest of the raid) and **trade** (swap a find for a draw; fixes dilution without the power loss). Prune-early is paid in run-strength, ban-late (§8.3) is paid in tokens — two curation instruments, self-priced, no rule needed. Curation verbs live in shops and occasional rooms (run-currency's strong sink); **pruning scarcity is the balance knob** — abundant deletion walks the system back to cherry-picking.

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

**Control is purchasable, never total** (§7.9's progression-purchased control): **bans** shrink the drum, **rerolls** redraw, **re-pair** reshuffles the marriage, and the endgame surgical token **swaps partners between pairs** — earned via voyage activities and meta-progression. Two levers, cleanly split: *depth and curation buy the pool's mean; tokens buy the percentile.* The intended arc: early game keeps what the hold gives (**bestowed** meaning — fate's souvenirs, scavenger provenance); endgame curates precisely (**authored** meaning). The marriage RNG is the one throttle no curation can beat — that is its job; tune it knowing it's the last wall.

**§7.5 guards (law, not intention)** — this is the certain-effort/probabilistic-reward shape at the peak-end moment, the most regret-dangerous structure in the doctrine: (1) **never zero, never assigned** — pick-1-of-3 is the floor, the player always makes the final pick; (2) the downside is **self-authored** — the drum's floor is the player's own in-run curation; (3) **control must be plentiful for the invested** — variance for the unprepared, near-authorship for the prepared; (4) **playtest tripwire**: if testers say "the run was ruined at the door," the shape has turned toxic and control gets cheaper. Frame as *loading the hold* — choosing treasure — never as discarding finds. Edge rules: under-stocked types produce **partial gear** (legal, lesser, bankable); duplicates legally weight the drum.

**Provenance (named design goal).** Every piece is born from a specific raid — field-tested, chosen at the run's peak-end moment, stamped from the run log (*"forged in the third ring, extracted at 2 HP, seven finds released"* — auto-lore from telemetry, zero authoring; the mechanized sprinkle). Player names the piece at the ceremony. **Meaning requires longevity**: the economy favors upgrade-in-place (deepen ceilings on existing pieces) over replacement; retiring a piece should be rare and momentous. Flaws make the biography — drafted gear has quirks, and quirky gear is personal gear; best-of-9 gear would be optimized and anonymous.

### 8.4 The dungeon: rooms and routing (specced 2026-07-02)
**The frontier.** After each cleared room the player is offered **exactly 3 next-room options**; deeper map structure is not visible. The fog is canonical, and deliberately paired with odds-manipulation (below): you cannot route *to* the rooms you want, only bias *what the future offers* — you steer the distribution, not the path. (Run-scale twin of §6.1's one-step lookahead. Do not add full-map visibility later: it collapses odds-rooms into dead picks.) A room card shows **both the threat and the reward** before you commit (full-information doctrine, §6.1/§7.6 — first-pass lean; if three threat-previews overload the phone, degrade threat detail before reward detail).

**Room reward types** (the frontier draws from these; pool weights are authoring surface):
- **Crafting rooms** — present finds; accept-or-refuse feeds the vessel (§8.1: every acceptance is live power now and a ticket in the extraction drum). Curation services (prune/trade) appear here and in shops.
- **Odds rooms** — reweight future offers (branch/rarity weights). They only pay with enough run left to amortize — weight them toward early-run.
- **Resource rooms** — currency, healing, boons: immediate, this-run-only. **Currency is never banked** (decided 2026-07-02); persistent currency would rebuild the accumulation economy §8.1 forbids.
- **Shops** — two kinds: crafting-operation shops and run-boon shops. Spend run currency; unspent currency burns at extraction.
- **Structural rooms** — skip or add rooms on the current floor: run length as a player dial, priced automatically by the HP clock (§7.4) and feeding the extract-or-push decision (§8.3).

Baseline run stays ~6 rooms (§1.4); structural rooms bend it (first-pass bounds 4–9).

### 8.5 Gear, beads, and the preset tree (canonical 2026-07-15 — supersedes the 07-02 specialty-tree draft; see design-history note in §8.6)

**Core objects.** A **node ("bead")** is a named effect from a specialty catalog (first drafted catalog: crit — `docs/crit-tree-draft.md`). Notation: `Name≤m` = an owned bead with **max-charge ceiling m**; `Name@c` = that bead slotted at **chosen charge c ≤ m**. A **gear piece grants at most two beads** ("two dimensions"); a bead's ceiling is the gear's quality axis. Gear persists (§1.4). *(Open: whether gear also carries one conventional effect-mod — a "soul slot" — beside its beads.)*

**The preset (plan).** Between runs — couch-mode, no time pressure — the player strings owned beads in **any order** at chosen charges. The plan persists as knowledge; **activation is run-scoped**. In-run, **each cleared room advances the string by one room of charge**; a bead lights when its charge is paid, so arrival = prefix sum. Charge is one player-facing number doing four jobs: cost, power scaling, awakening time, and (via ceilings) the gear chase.

**Laws (all load-bearing):**
- **Free order** — the player composes their own power curve (early spike vs late ramp); the tuple *is* the curve.
- **Vesting floor** — beads at charge ≥3 cannot light before ~room 4 (first-pass), regardless of composition. Guaranteed power is priced in schedule; banked gear being the real floor is why cheap early keystones must be impossible.
- **Discovery-gating** — only nodes encountered at least once (any run's offers) are plannable; unmet nodes render as silhouettes. First contact is always discovery; the plan guarantees only *re*-acquisition.
- **Collision-skip** — a preset node acquired mid-run via offers is skipped by the string; everything after arrives earlier. Luck pays in tempo.
- **Stacking law** — copies of a node stack in **frequency/coverage, never magnitude**; charge scales one instance. Every node is authored *at the stack* (simmed at 1/3/6 copies) and per-node charge curves are sim-gated (§5.3 discipline: nothing goes multiplicative).
- **Clock laws** — copies of clocked effects **auto-stagger** (phases distributed; "more often, never together"); ripe clocks **auto-fire** (no holding — banking a *resource* is economy, banking a *timing* is staging). Proc-vs-clock is a trial-count function: short fights want clocks, long fights want procs.
- **Closed verb set** — no new inputs, ever; all effect agency routes through existing gestures (e.g. mark contagion is "aiming" spelled in swap). Verb-reactions fire on **commit, never staging** (the rotate_heal law), with staged consequences ghost-previewed.
- **Exclusion graph** — mod-level mutual exclusions enforced on the item, un-bypassable by any sequencing.
- **Legendary cap** — catalogs run common/magic/rare/keystone; **legendary/relational effects never enter the tree** (offer-and-route-only chase).
- **Die primitive** — *if it generates value, it's a die.* Bonus dice (e.g. a crit mark's +1d4) are first-class, scope-tagged (`hand`/`bonus`), roll **at creation** (visible all planning phase — never at resolution), and cross-scope reach is **sold via bridge keystones, never ambient**. Synergy through the shared primitive: linear authoring, multiplicative build-space, exclusion graph polices intersections.

**Progression = plan-space.** Ceilings bound charges, so the viable-schedule space grows with the stash — better gear buys *bolder compositions*, not bigger numbers (§4.4 horizontal-lean). The binding constraint migrates from poverty (few beads, short strings) to schedule (rooms bind; you can never awaken everything). Planning never trivializes, structurally. The endgame chase is assembly ("six `Keystone≤5` beads"), not inflation — duplicates are the chase, never dead loot.

**Crafting verbs, re-derived:** **deepen** = raise a bead's ceiling · **widen** = add a gear's second bead · plus conventional offers per §8.1 (all pick-1-of-3-or-decline). Items still start blank (base carries a trivial implicit only); attempts-are-rooms; undo = opportunity cost. Anti-patterns carry over from 07-02 (conditions satisfiable by free re-sorting; unpriced heal/regen; blind-roll crafting) — with one repeal: *percentages are now legal where trial counts support them* (see regime note).

**Regime & epoch note.** Combat is moving to a lengthier, costlier fight regime. The **rooms↔rounds exchange rate is an undeclared load-bearing constant** (§8.6.1) — every number above is first-pass **epoch-2**, and all epoch-1 sim tables (the short-fight gauntlet: §5.3, §7.7 baselines, the 07-02 run-log analyses) are historical. Per §5.3's own precedent: don't mix the tables.

### 8.6 Open decisions (updated 2026-08-05)
1. **Rooms↔rounds exchange rate** — target rounds per fight. Gates every numeric decision in §8.5 and the crit catalog; declare before any tuning sim.
2. **⚑ P/S–bead reconciliation (owner confirm):** §8.1's synthesis reads a gear's two beads as its kept prefix + suffix (mods *are* nodes, classed by the arithmetic-vs-policy test). This resolves the old "soul slot" question (the suffix is the soul) — confirm or correct before Code models gear.
3. **Vessel tuning knobs (all sim/playtest-bound):** pruning scarcity (the cherry-picking guard); marriage-throttle strength vs token pricing; late-run encounter scaling against fat vessels (the difficulty curve now inherits the accumulation curve); the exit-emotion tripwire (§8.3 guard 4) as a named wave-3 checklist item.
3. **Specialty transforms' new home** — the unlock/block/weight machinery from the 07-02 draft now targets *node catalogs and offer pools*, not item mod-pools; scope it when the second catalog is drafted.
4. **Crit-tree rulings** (see `docs/crit-tree-draft.md`): mark persistence scope (fight-scoped lean vs the resonance carryover precedent); apply-twice semantics pin; Constellation's residual scarcity.
5. **Sealed banking (lean: yes)** and **live under-construction item (lean: yes)** — carried from 07-02.
6. **Boon/relic scoping** — deliberately still fuzzy (§12.2.9b).

*Design history (retired this sprint, kept for the trail): the room-tax recovery model (punished ambition in certain-cost currency — §7.5 violation); the keystone-terminal law (superseded: charge cost + vesting floor price certainty better); the tier=rarity=cost unification and the lattice/blank-transit model (superseded by the bead-bag + charge model — the jobs survived, the scaffolding didn't).*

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
- **Dice** — three per player, each a fixed color (RED/GREEN/BLUE) with a value 1–6 re-rolled each round.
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

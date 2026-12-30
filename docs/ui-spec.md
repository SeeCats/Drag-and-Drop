# Combat UI Specification v3 — "Solo" (PC 1920×1080), then v2 (superseded), then v1 (archived)

> **Provenance:** written by Code Claude 2026-09-17 from the owner's final playable prototype,
> committed at **`docs/combat-ui-mock-solo/Combat UI Solo.dc.html`** — the deliverable of the
> 08-30→09-17 UI rabbit hole and the fulfillment of the 09-06 v3 direction note (absorbed here).
> THE MOCK IS PLAYABLE: its embedded logic is the real grammar (swap-gamble, deterministic rotate,
> anti-type by element, factors floored at 1) — acceptance reference for feel, not just pixels.
> Divergences from the 09-06 note, final mock wins (owner-built): the dice rows are DIAGONAL
> CASCADES, not column-aligned; the Mark's plate sits TOP-right, mirroring the hunter's top-left.
> Art laws (stroke, spacing, palette doctrine) live in `art-direction-2026-09-06.md` — cited, not
> restated; the working hexes below are its soft set.

## 1. Core object grammar

- **Dice are objects again**: hand-drawn hexagonal stroke frames (element hue, dark-open interiors)
  floating over elliptical ground-shadow **slots**, wearing the roll as a face: operator + numeral
  (`+4` base, `×3` mult, `−2` anti). The slot is the station — it stays; dice move between slots.
- **The hunter is a witness, not a die**: one oversized green line-art bust (open contours, no fill),
  screen-left, facing the Mark top-right. Confrontation axis at 1-v-1.
- **The System speaks in equations and flash lines** (`Mark terminated` / `Link lost — jacked out`) —
  arithmetic shown, never gauges.
- Die-tokens float beside the die (`+1`, 26px); slot-tokens sit by the slot caption (`M` letterform).

> **Branch 6 "Party" (2026-12-20):** built as `combat/party/party.tscn` from `docs/combat-ui-mock-branch6/ui-spec-branch6.md`, plus owner placements 12-20 (the incoming-token box placed then at y 866–906 was replaced 12-21 by ghosts: each token about to land shows dimmed, 40px above its spot's ordinary token, hover lists what lands there and when); Mods button bottom-right as below; monster token badges as white subscripts at each number's bottom-right; win / loss flash centred at y 456–504; Deal-line icons 36px. The voyage loads Branch 6 since 2026-12-21 (owner); Branch 5 below is kept as the fallback layout (`pc.tscn`).

## 2. Layout — Branch 5 "type scale + rhythm" (layout of record since 2026-12-08)

Source: owner's `ui-spec-branch5.md` + mock, committed at `docs/combat-ui-mock-branch5/`
(supersedes Branch 3, kept at `docs/combat-ui-mock-branch3/`). **Layout only** — the branch's
mechanics lines (lime 1–6, anti matching by colour) are prototype leftovers, NOT canon; rules live in
the GDD. Owner rulings at adoption: **no TIER caption**, and the **default Godot font** stands in for
Alegreya Sans (the spacing rule was tuned on Alegreya, so gaps may read slightly off).

Layers, back → front: black void · vignette · stars (glow, then crisp) · hunter body, then hand ·
mark art · HP plates · mark dice + labels · preview with ✕/✓ · chevrons, player dice + labels ·
round label, resolution flash.

**Type scale (four sizes only):** caption 26 (slot labels, round label, `M` token; uppercase,
tracking 4) · body 32 (names, HP numbers, `+1` badge) · title 40 (Deal/Take, ✕ ✓ ‹ ›, dice operator
glyphs, flash) · display 72 (dice numerals).

**Midfield = one block** (columns x 730 / 960 / 1190, spacing 230, measured before the nudge), built as
one `Midfield` group in `pc.tscn`. **Optical nudge: the group sits 40px right of canvas centre**
(owner, 2026-12-08: the big hunter on the left makes a canvas-centred block read as left of middle);
tune it with `Midfield`'s x offset only. Spacing rule: die → its
label 8px; between groups 40px.

| block | y | notes |
|---|---|---|
| mark dice | 382–502 (centre 442) | 138 box at 0.87 ≈ 120, same size as the player's |
| mark labels | 510–536 | |
| preview | 576–680 | box x 560–1360; Deal / Take 40px, 12px apart; ✕ at the left end, ✓ at the right end |
| player dice | 720–840 (centre 780) | |
| player labels | 848–874 | `M` slot-token beside its label |

| element | where |
|---|---|
| vignette | radial toward the mark: centre 74%/30%, r 70% · #0e1218 @0 → #080a0e @.5 → #030405 @1 |
| hunter art / hand art | left 0, bottom 0, height 656; hand = same rect, translate (100, 40), scale 0.8 about (562, 576) |
| mark art | (1517, 150), always stretched to exactly 280×464 regardless of the art's aspect (owner ruling 2026-12-08; author monster art at 280:464 to avoid distortion) |
| HP plates | identical: 440 wide, name + HP number 32px on one line, bar 440×8 r4 10px below. Hunter (40, 313); Mark (1440, 40), right edge 1880 |
| HP bars | track rgba(63,174,106,.12), fill #3fae6a, pending loss #1d4a2f; text `20/20`, or `20 → 14` while staged |
| rotate chevrons | `‹` x 576, `›` x 1280, top 746, 64×68, centred on the player dice |
| round label | (40, 40) caption 26 #5d6874 `Planning · Round N` (sentence case) |
| resolution flash | centred, top 180, 40px |
| `+1` die-token | 26px off the die's right edge, 12px down, 32px white |
| reduced numbers | only the final number, red #cf6679 |
| on a kill | no preview text — the mark glitches (not built yet) |
| mods button | bottom-right corner on BOTH screens (combat + voyage): 160×56, right/bottom edges on the 40px margin → (1720, 984)–(1880, 1040), anchored bottom-right; text `Mods`, caption 26; height matches ✕ ✓. Click or Tab opens the run-mods panel (this run's boons: id, tier, description; base kit not listed), growing up-left from 16px above the button; body text 26. Never takes focus (Space stays commit). Owner, 2026-12-10 |
| incoming tokens | planning only; one row of 32px white glyphs, 8px apart, centred over the mark dice, 58px above their top (box spans the three mark dice, 40 tall); hidden when empty. Holds every token about to land: the staged move's commit placements (from the commit dry run), then the monster's next-round placements. Hover = built-in tooltip `Vuln 1 · lands at commit → the monster's MULT` / `Toxic 2 · lands next round → a random die of yours`; random cells show their target text, never a dry-rolled cell (owner 2026-12-17: one mixed row, timing only in the hover; layout provisional) |

Dice: numeral 72 (operator glyph 40 at .85), art opacity .8, bob 6px at 5–9.2s staggered, no rotation;
picked die = 3px ring + 30px glow in its colour. Slot shadows hidden.
Open (from the branch): label colour vs die colour mismatch, mark dice far from the Mark,
✓ has less weight than the preview text, ✕ ✓ ‹ › under 44pt on a phone.

## 3. Color (working values; doctrine = art-direction-2026-09-06.md §4)

| use | value |
|---|---|
| BASE / MULT / ANTI elements (soft set — idle) | #e480e2 / #8dbe31 / #1bc2ca |
| element ceilings (flash states ONLY) | #ff00ff / #b0ff00 / #00ffff |
| System / monster | bars #3fae6a, plate text #74b890 |
| reduced preview terms | #cf6679 (a factor the enemy cut, and the result it poisons) |
| flash win / loss | #8fd9ad / #cf8a8a |
| stars | out of combat BLUE #9fc4ff+#c2d8ff; in combat RED #ff9fa5+#ffc9cd; glow-blur underlayer |
| void | pure black default; tinted-black mood variants (green/blue/violet/red) exist |

Halos (soft/neon drop-shadow formulas) exist, **default OFF**. **Swatch update deferred** until the
new scene replaces the played combat scene (legacy UI still reads Swatch's pure-neon values).

## 4. Type & motion

- **Alegreya Sans**; numerals weight 400 — the operator carries the meaning, not boldness.
- Idle bob: translateY 0→−6px ease-in-out, periods 5–9.2s, phases staggered. Dice never rotate (Branch 3).
- Picked die: ring `0 0 0 3px <element>` + 30px glow.
- Brush-stroke frame/line SVG symbols sit in the mock defs for future panel decoration.

## 5. Interaction (canonical, from the mock's logic)

- **Tap-tap swap** — first tap rings, second tap swaps; the LIFTED die rerolls (the gamble); same-die
  tap unpicks. **Chevrons rotate** deterministically (no reroll). One staged move; ✕ reverts to the
  round snapshot, ✓ commits. SPACE/ESC keybinds carry from v2 intent.
- **Anti-type = the element in the ANTI slot**: magenta→Armor (cuts Mark's base), lime→Evade (cuts
  mult), cyan→Strip (cuts Mark's anti). Factors floor at 1 (matches `compute_outcome`).
- Kill preview: Take `0` — the kill skips the counter.

## 6. Open items

- Carried from v2 by the 09-06 note, not yet in the mock: hover-inspector, mods drawer, shield-proc
  stack (single bubble = trivially justified at solo link) — owner re-rules when each comes up.
- `monster2.svg` is placeholder mark art (carries embedded refs — STRIP before game import);
  eyeball/box/cube svgs are spare parts.
- The cast outside combat = open Design page (⚑, single-hunter ruling).
- Wings + the three-girl pipeline: dormant in `combat/pc_legacy/` and `assets/girls/`.

# Combat UI Specification v2 — PC-first "Void Ledger" (SUPERSEDED 2026-09-06 by the v3 note above; §4 palette superseded by art-direction-2026-09-06.md)

> **Provenance:** owner-authored spec, landed in-repo 2026-08-25 by Design Claude at owner direction
> ("odd — seems like it never got added properly"). Text below is the owner's, verbatim.
> **Supersedes** the portrait S0–S3 band spec (v1, archived in full at the bottom of this file —
> superseded per the 2026-08-25 platform pivot, GDD §1 note: Steam-first, landscape-first).
> **Source-of-truth mock committed 2026-08-30: `docs/combat-ui-mock/Combat UI.dc.html`** (+ support.js,
> crew SVGs, noise/shield-mesh bakes). Known spec↔mock divergences, spec wins: halo formula (spec 6px+26px;
> mock soft=2px+9px, neon=2+8+28px — treat the mock's as the tuned values, spec's as the intent) and the
> 2a caption's "Cancel/Commit still hidden" (stale prose — the mock's axis column renders both, as §3 specs).
> Palette note: this spec's values are authoritative and supersede the uncommitted terminal-green
> first-pass hexes from the 08-22 color discussion; the System-voice concepts (green = the System's
> exclusive channel, monospace utterance, never-degrades composure) remain design-lane doctrine and
> are compatible with §4's scouter-green family.

Supersedes the portrait S0–S3 band spec. Source of truth mock: `Combat UI.dc.html` (1920×1080).
Placeholder art: Maggie/Cindy/Emma SVGs (crew), three wireframe cubes (monster).

## 1. Core object grammar

One law, both sides. Every combatant is:

> **dark silhouette + element halo**, standing on a **station circle**, under a **shared HP bar**.

- **The character IS the die.** Element = halo color. Current roll = bare white numeral at chest height (38px, dark glow for legibility, no roundel).
- **The station is furniture.** It owns the role word, the contribution math, and slot-tokens. It never moves.
- **Travels vs stays (§5.1 carryover):** die-tokens (e.g. `+1`) ride the character; slot-tokens (e.g. `M`) stay at the station.
- Formation = who stands on which station. Formation change = characters visibly trading stations (per-station poses sell it; art TODO).

## 2. Screen layout (1920×1080)

Mirror symmetry around x=960. Crew side centered ~x470, monster side ~x1450.

| element | crew | monster |
|---|---|---|
| HP text | x370–570, y290 | x1350–1550, y290 |
| HP bar | x270–670, y310, 8px | x1250–1650, y310, 8px |
| silhouettes | x191/421/652, top 392, h320 | cubes at y450–540 band |
| roll numerals | chest height, y496 | (on stations, in captions) |
| station circles | cx 240/470/700, cy 712, rx78 ry17 | cx 1260/1450/1640, cy 728, rx66 ry14 |
| role caption | y772 (15px, letterspace 2.6) | y772 |
| value caption | y796 (21px) | y796 |

Status strip top-left (x48, y38): `☰` glyph + `PLANNING · FIGHT 1/3` — 13px, letterspaced, #5d6874. No box.

## 3. Axis ledger (center column, x=960)

Single centered column, one rhythm (12px number→caption, 6px caption→sub):

```
14              ← DEAL number, 46px/700 white
DEAL · EXACT    ← 15px #8d97a3, letterspace 2px
SHORT BY 10     ← 13px #6f7c88
──────────      ← divider 220×1px rgba(93,104,116,.3), 13px margins
[ COMMIT ]      ← button, green
[ CANCEL ]      ← button, muted red, smaller
──────────
6               ← TAKE number, same grammar as DEAL
TAKE · EXACT
HP 20 → 14
```

Buttons: 1px hairline border, 4px radius, faint dark fill; brighten on hover. No keybind labels on screen (SPACE=commit, ESC=cancel go in hints). Column starts y376.

## 4. Color

| use | value |
|---|---|
| BASE element | #ff00ff (magenta) |
| MULT element | #b0ff00 (lime) |
| ANTI element | #00ffff (cyan) |
| monster | #3fae6a (scouter green) |
| HP bars (both sides) | fill #3fae6a on rgba(63,174,106,.14); projected loss #1d4a2f (same hue darker — never a third hue) |
| shield/shell | #bfeee8 family; proc core pure white |
| captions bright | #dfdfdf / element pastels (f8ebff / edf9d9 / d3f9ff) |
| captions dim | #8d97a3 / #6f7c88 / #5d6874 |
| commit green | #4e9b6f border, #8fd9ad hover |
| cancel red | #963b56 border, #cf8a8a hover (only red on screen) |

Halo: `drop-shadow(0 0 6px C) drop-shadow(0 0 26px C)` at ~0.75–0.8 alpha ("soft"; "neon" variant adds a third tighter shadow).

Rule: saturated hue = identity (characters). White = energy (shield, verdict numbers). Never spend white on identity or hue on energy.

## 5. Shared HP + containment

- One HP bar per side, identical size/color both sides.
- Justification object: the **shield bubble** (crew) — invisible until hit. Monster equivalent: faint constellation hairlines linking his three bodies (rgba(63,174,106,.3)).
- The bubble is a sphere ~r430 centered on the crew (c. 470,530 after lift). Never drawn at rest.

## 6. Shield proc (hit-taken moment)

All layers hit the SAME frame (~17ms attack), recover on one shared envelope (~0.8s). No cascade. Loop mock: 3.5s cycle, impact at 55.5%.

Layers, top to bottom:
1. **Noise burst** — fullscreen grain (bake: 512px random, ~55% coverage), overlay blend, opacity 1 → 0 in ~150ms.
2. **Inversion blink** — fullscreen white, `difference` blend, ON for ~25ms (1–2 frames). Godot: fullscreen invert shader.
3. **Scene dim** — black overlay 0 → .24 → 0 over the envelope. Covers characters too.
4. **Crew desaturation** — saturate(1) → 0.2 → 1, same envelope.
5. **Impact flash** — 150px radial, pure white core → teal edge → transparent; scale 1.2 → 1, gone by 60% of envelope.
6. **Hex mesh** — sphere-wrapped honeycomb (`assets/shield-mesh.png` bake: orthographic mapping onto r430 sphere, hexes ~48px, visible only within ~0.62 rad of impact point), brightness 2.8 → 1, opacity → 0 with envelope.

Impact point is supplied by the attack animation; the mesh bake takes it as a parameter.

Audio: rumble at impact (mock: noise through lowpass 400→60Hz, 1.4s, exp decay). Placeholder — replace.

Planned (not in mock): hit-stop 60–100ms, screen shake 2–4px, HP ghost-drain (white lingering segment), knockback lean.

## 7. Tooltips — two hover targets, fixed inspector

Cards render in a FIXED stack top-left (x60; character card y60, station card y224), 260px wide, never at the cursor.

- **Hover character** → her card: current roll (26px) + `of 1–12` range, divider, passive list, die-tokens. Border = her element at .35 alpha. No name.
- **Hover station (circle or caption)** → slot card: role word + plain meaning (`BASE — damage per hit`), the math (`die −2 → 7/hit`), slot-tokens. Border = slot color.

Card: rgba(6,9,12,.92) fill, 1px element border, 4px radius, 13px body.

## 8. Mods drawer

- Closed: 28×100px tab on left edge, mid-height, vertical `MODS` label.
- Open: 380px left panel, rgba(5,8,11,.96), teal hairline right edge.
- Contents: **beehive** of pointy-top hexes 96×110, row step 82px (~0.75h), odd rows offset ~half-width, ~3px uniform gap between cells. Filled cells: element-tinted rim + dark interior + glyph. Empty sockets: faint gray rim.
- Drawer overlays the tooltip inspector corner — the two are mutually exclusive states.

## 9. Interaction affordances (designed, not mocked)

- Hover a station: circle brightens, cursor grab; swap targets shimmer.
- Drag girl → station: staged swap; captions show ranged values (`7~12/hit`) while staged.
- COMMIT resolves; CANCEL/ESC reverts.

## 10. Open items

- Real monster art (cubes are placeholder; must follow silhouette+halo law).
- Per-station character poses.
- Combat log line ("last turn: …") — deferred.
- Impact feedback stack §6 planned list.
- Sound design (mock rumble is scaffolding, as is the SOUND toggle in the status strip — do not ship).
- **Lookahead omission is deliberate (owner ruling 2026-08-25):** v1's T4 "incoming:" demand hint is retired, not forgotten (GDD §6.1 amendment). The disclosure floor is the monster's committed current roll visible before commit. ⚑ Lean: monster's full rotation on its §7 hover card. Authored boss telegraphs are board content (wind-up tokens), never a chrome strip.

---
---

# ARCHIVED — Combat UI Specification v1 (portrait S0–S3 bands; superseded 2026-08-25)

*Kept verbatim for the trail. The portrait grammar becomes the future mobile port's starting point (GDD §1 platform note).*

# Combat UI Specification

Owner/maintainer: **Code Claude, user-directed** (Fable/dedicated-UI model suspended 2026-06-12; UI work runs in the Code session for now). Code builds against this *and* keeps it current.
Canonical-location rule applies: concepts defined here are cited elsewhere, never restated. GDD §9 will be reduced to a pointer at this file once the spec stabilizes.

Status: **READY FOR BUILD** — layout, object model, input mechanic, motion, and color all decided; input validated on-device (`docs/prototype/combat-ui-prototypever3.html` — user-renamed during phone transfers). Code Claude builds against §8 acceptance criteria; verification per §8 screenshot protocol. Remaining open items are styling-level, non-blocking.

---

## 1. Canvas & device constraints

- Logical canvas **540 × 1140** (`project.godot`), `canvas_items` stretch, `expand` aspect. Width is effectively fixed at 540; height varies ~960 (16:9) to ~1230 (21:9+).
- OS safe insets: reserve ~40px top, ~25px bottom. Nothing interactive in the insets.
- Exactly **one elastic band** (S1, see §3) absorbs all height variance. Every other band is fixed-height, anchored top or bottom.
- One-handed portrait, right thumb baseline; left-handed mirror is a settings toggle (GDD §9.3) and must cost zero layout work — the layout is horizontally symmetric.
- Thumb line at ~45% screen height from the bottom: everything below it may be touchable, everything above it is read-only.
- Minimum touch target: **80px** in the smaller dimension. **Visual size ≠ hit size**: small icons (e.g. the 24px menu glyph) get an invisible padded hit area up to the 80px minimum; the rule constrains hit areas, not artwork.
- Occlusion rule: during any drag, live feedback must render **above** the touch point — the hand covers everything below and right of the finger.
- Depth rule: combat UI is **max one level deep** — canonical statement in GDD §9.1 ("One level deep, everywhere").

## 2. Information hierarchy

The UI answers, in priority order: "which of my moves do I want" → "what is the state" → "what is staged" → "what comes next" → "what just happened".

- **T1 — the decision** (always visible while planning): projected outcome of the current arrangement — deal on the knob face, take as the dim segment of the player HP ring, kill/short-by verdict docked under the monster's HP readout. Previews are exact and labeled as exact. Alternative-move outcomes are one *reversible* gesture away: staging IS the preview (flick to see a rotate, drag to see a swap's range, cancel freely) — this consciously supersedes the wave-1 "show rotate-left/right side by side" ghost idea.
- **T2 — the state**: own dice (value + element) inside their slot containers; monster's committed roll mirrored on the same columns; ANTI mode named in words ("Evade −N their hits"); both HP bars with projected post-combat values.
- **T3 — commitment state**: staged vs committed, staged-reroll marker = the slow tumble (§7, no text badge), undo affordance, current phase.
- **T4 — lookahead**: the monster's next pattern as a **recognition-first demand hint** — what it demands of the player (mode icon + word, e.g. "incoming: evade"), NOT raw numbers; exactly one step ahead. Canonical rationale: GDD §6.1 (plan by recognition, conveyor planning); the teaching-gauntlet exam (slime spike) depends on this reading. Numbers may exist behind a tap at most. Also: gauntlet progress.
- **T5 — resolution feedback**: per-hit damage numbers, MISS/Blocked pops, combat log (behind a toggle).

## 3. Zone map (vertical bands)

Heights given at 540×1140; S1 is the elastic band.

| Band | Height | Role | Touch? |
|---|---|---|---|
| safe inset | ~40 | — | no |
| **S0 status** | ~50 | menu button in the LEFT corner (rarest touch gets the hardest reach; mirrored by left-hand toggle), then phase + gauntlet progress; next-pattern demand hint at right (T4, recognition-first) | menu only |
| **S1 sky** | elastic | monster centered in its scouter reticle (HP ring = surviving arc); HP numbers + kill-verdict line + exact tag docked top-right as one block; green callout fan from the reticle down to its chips; full-screen starfield lives behind everything | no |
| **S2 monster roll** | chip row | the monster's committed roll chips, column-aligned, sitting snug ~8px above the tray slots (his numbers cap your columns) | no |
| **S3 tray** | ~330 | slot squares with VP cubes → captions below → knob wearing the **player HP ring** (bright = survives, dim = projected take, track = missing; exact text beneath), Cancel/Confirm flanking wide; teal callout fan from the HP ring up to the columns | YES |

The old S2 threshold strip and the player HP *bar* are **abolished** (staring-phase decisions): the verdict docks at the monster per the per-actor rule, the player's HP became the knob ring, and resolution numbers fly at the actors they hit. Governing rule that killed them both: **no full-width horizontal element may cross the column field** — the gaze flows down the columns and horizontal elements read as fences. (Region edges at the screen's extreme top/bottom are exempt; a console-plate variant was tested and rejected because its top edge re-created the fence.)
| safe inset | ~25 | — | no |

Docking rules for future features: per-dimension things (status icons on a stat, ghosts) live in their column; relational things (thresholds, projections) live in S2; per-actor things (HP, statuses, relics) dock to that actor's band. A feature that fits none of the three is a design problem, not a layout problem.

Size-token rule (user-caught, 06-12): **a size difference must encode a meaning difference.** Same-kind elements share one size token — the two text strips (S0, S2) share 50. Meaningful contrasts (elastic S1, the 330 tray) stay. Don't introduce a new height/width value without naming what the difference means.

## 4. Column spine

- One shared **N-column grid** runs through S1 (monster roll mirror) and S3 (player tray). Columns align vertically: damage above damage, defense above defense. The alignment **is** the encoding of the slot-pairing rule — no extra explanation UI.
- Slot order, fixed forever: **BASE left, MULT middle, ANTI right.** Position is meaning; it never changes at runtime.
- N is data-driven, currently 3. Nothing may be hand-positioned; the layout must survive N=4 (the GDD widen-the-loop tripwire). At N=4, columns are ~120px wide — still above the 80px touch minimum.
- Each S3 column holds: the slot square (touch target) with the dice cube centered in it, and the column's live contribution in words/numbers directly below the square (e.g. `5−2 → 3/hit`; ANTI: mode name + effect) — see §7.1 for the cube rendering.
- The ANTI container tints to its current dice's element. This tint must update live while dice are moving.

## 5. Object & interaction model

**DECIDED:**

- **Zones are furniture; dice are the only movable, grabbable objects.** Zones/slots never accept touch input and never move. (Kills the legacy 6-zone hack; `swap.gd`/`rotate.gd` dual zone-rows collapse into one tray input controller.)
- **Rotate moves the dice**, one column step left or right, slots stationary. Rotating zone meanings under static dice is rejected — it destroys position-as-meaning and breaks the S1/S3 mirror alignment. The variant "zones rotate but snap back to canonical order at round start" is also rejected: combat still resolves on a misaligned board, and the reset adds round-start dice motion that carries no information.
- **Staging before commit** (per playtest decision): any move is first staged (shown, revertible), then committed explicitly. Swap's reroll fires **on commit only** (anti-scumming). The will-reroll marker is the staged die's slow tumble (§7) — no text badge. Principle: minimize *irreversible* steps, not steps.
- Direction-split gestures (horizontal swipe = rotate) are **rejected**: undiscoverable, misfires while walking.

**INPUT REWORK 2026-07-06 (user + Design call) — supersedes the flick gestures below:** **swap = tap-tap** (tap a die → steady bright border marks it, candidates pulse; tap another → they exchange, the first-tapped lands there and rerolls on commit; tap the same die again → deselect) · **rotate = drag a die onto any slot** (the row cycles so the dragged die lands where dropped; the drop point feeds the settle animation; a press becomes a drag past ~12px) · **knob = display-only** (deal + HP ring keep their home; no input). The 2026-06-11 flick validation no longer covers input — both new gestures need the same one-handed divided-attention revalidation (wave-2). Bullets below describing flick staging, the turnable-knob affordance (notch/ticks), and §8 criteria 9–10 are **pending a reconciliation sweep** — read them as historical until swept.

**DECIDED — row + knob.** Condition met 2026-06-11: knob flick passed a real-thumb test (one-handed use with attention divided — user operated it while eating with chopsticks; no misfires reported).

- Dice sit in the **horizontal row of slot containers** (column spine per §4, fully restored). Below the row, centered: a **rotate knob**. Gesture = **horizontal flick on the knob**: release point lefter than touch point → rotate left, righter → rotate right, under threshold (~18px) → nothing. The rim visually turns with the finger and snaps ±120° on release. Continuous rotary tracking REJECTED — with one move per turn and only 2 distinct rotations, angle tracking adds misfire surface with zero expressive gain. Repeated flicks step the staged arrangement (flick back = un-stage). **Dragging a dice onto another dice = swap.** Knob is the only rotate handle, dice are the only swap handles — no shared touch targets.
- **Cancel and Confirm flank the knob** — Cancel left, Confirm right (right-thumb-nearest; mirrored by the left-hand toggle), spread wide of the knob (fat-thumb crosstalk). This RESOLVES the commit-gesture question: visible buttons, not tap-the-dice-again.
- **The knob must look turnable** (user-caught when the HP ring made it read as a gauge): grip ticks around the face rim + a bright orientation **notch**. The notch sits turned ±120° while a rotate is staged (this is how criterion 9's "visibly displaced" is rendered) and the whole face follows the finger mid-flick. The HP ring wraps *outside* the face and is never touchable; the hit area is the face only.
- **Player HP = the ring around the knob** (the dial is your body — the thing you turn is the thing that bleeds). Bright arc = survives, dim = projected take, dark track = missing; exact numbers in text directly beneath. The horizontal HP bar is abolished (gaze-fence rule, §3).
- **Monster presentation keeps the scouter reticle**: HP ring around the sprite (surviving arc = kill threshold made visible), reticle ticks; its three stat chips sit in a row beneath the ring, column-aligned with the player's slots. The reticle is presentation; pairing is taught by column alignment, not angles.
- **The wrap animation (built 2026-07-06, was design debt).** On rotate, the end dice must travel to the row's other end. It must visibly arc over the row (not teleport) or rotate reads as chaos. Built as a FLIP flight: dice slide one column from their value's source slot, the wrapper arcs over the row (`Dice.fly_from` + controller `_animate_rotate`; see CLAUDE.md). The wrap path is animation only — never drawn as standing UI (it costs a band of dead space; learned from mockup).
- **Tight-grouping rule:** the tray is ONE cluster — HP, dice row, knob touch each other with minimal gaps. Controls and the objects they act on must read as a single unit; spacing between unrelated bands is where slack goes, never inside a control cluster. (S3/S4 merged accordingly, see §3.)
- **Deal-on-the-knob (proposed, test in prototype):** the projected deal total rendered on/at the knob face — the only interior spot dice never cross; "tune the dial, read the dial." If adopted, take anchors at player HP and S2 shrinks to a thin threshold strip (kill/short-by-N/exact + resolution-number flight path), reclaiming ~60–80px. Cramming rule that governs this: a datum may be squeezed into a gap only if its position encodes a relationship (e.g. product between its factors); never park info on a motion path; one home per datum.
- **Validation status: ALL THREE PASSED** (2026-06-11, one-handed divided-attention sessions; prototype: `docs/prototype/combat-ui-prototypever3.html`). Knob flick: no misfires. Wrap arc: reads as rotation. Deal-on-knob: confirmed on the element-fixed prototype. Fallback (⟲/⟳ buttons) retired. Deal-on-knob + thin-strip S2 hereby ADOPTED (no longer proposed). **2026-07-06: the flick finding is superseded by the input rework (see §5 top); wrap-arc + deal-on-knob findings stand.**
- Archived candidates (for the record): full circular wheel (matched-angles, two-vertices-up — superseded: row+knob keeps its handle separation while restoring the column spine and ~60px of height); home-screen slide-to-fill (cannot express end-swap); handle bar; direction-split swipe (rejected: undiscoverable). Tap-tap remains viable as a redundant channel.

### 5.1 Mark notation — corner grammar (DECIDED 2026-08-05, forward-spec; owner's design)

Physics-notation positional grammar for the crit catalog's marks (crit-tree-draft §1: "die-marks and slot-marks need distinct visual channels"): **position carries scope.**

- **Die-mark = top-right of the die**, badge is a **child of the Dice control** — it therefore *travels* with the die through swap/rotate flights and grabs. The motion IS the semantics ("a marked die carries its bonus wherever it goes"): players learn "top-right travels" by watching the first marked die fly.
- **Slot-mark = bottom-RIGHT of the slot frame** (the Outliner), badge is a **child of the frame** — furniture; it never moves while dice fly through it. *(Corner choice is layout taste, not law — owner ruling 2026-08-08 after testing the ownership argument and finding it marginal at badge scale.)*
- **Ownership channel = host-tint glow (owner, 2026-08-08):** a die's token wears a faint aura of its die's element color (updating live as dice move — same grammar as §4's anti-container tint); a slot's token glows its column neon. Channel assignment: attachment = scope (travels/stays), glow = owner, family color = identity, position = layout only. **White-glyph ruling (owner, 2026-08-08, after silhouette-glow test):** the badge foreground (glyph + pips) renders pure WHITE — color on both glyph and glow was unreadable at badge size; the glyph is the filament, the glow the neon. Family identity = SHAPE alone on the board; `Glyph.color` is reserved for family-colored surfaces elsewhere (build panel, tooltips). Glow renders **full-saturation neon** (the halo-tone register existed to separate from colored glyphs; white foreground made it moot — `HALO_TONE_AMOUNT` parked in Swatch) and **tracks the host live** (dice recolor after badges spawn). Color registers: neon=geometry+token glows · frame_tone=furniture · text_tone=fonts. **Known collision, accepted:** element-linked families on their own element's die (ignite on a red die) merge aura and glyph — reads as extra-native, attachment still disambiguates; not a bug. Implementation (build-time A/B): soft backdrop patch vs canvas glow shader.
- The **alignment read**: a loaded column shows both badges on its right edge (die-token upper, slot-token lower) — vertical pair, no overlap.
- The badge's payload is a **value, not a dot** — the mark's bonus die rolls at creation and its number is visible all planning phase (crit-tree-draft §3); render as number or ghost pips. Position is the grammar, the value is the content.
- **One icon per corner — game law, not layout convenience (owner, 2026-08-05; ⚑ Design canonization pending).** A position holds at most ONE mark; a newer mark **overwrites** the incumbent. Consequences the UI leans on: no stacks/overflow/fans ever; same-target stacking is dead and compounding routes exclusively through the alignment game (mark the die AND the slot — spatial play replaces vertical stacking); overwrite-as-dispel (landing a mark on an occupied enemy position erases what was there). Sub-ruling Design owes: does a random proc (Glint) overwrite a deliberately-placed mark? Feel-bad tripwire on that for wave-3.
- **Superposition-tolerant alphabet (owner).** Mark glyphs are chosen so accidental overlap degrades gracefully (badge over busy die art, adjacent-corner crowding, any future exception to the overwrite law): glyphs come from **distinct topology classes** — closed forms (circle/square/diamond) vs open strokes (X/+/arrows) — plus distinct hues; color is never the only channel. ~~Taxonomy: closed shapes are containers, strokes are not.~~ **DEMOTED 2026-08-07 (owner's glyph assignments):** whether a family shows pips is authored per family (`Glyph.container`), not derived from topology — the first alphabet (**mark = the text "+N" itself — the plus sign IS the glyph, wearing the build's current mark power (owner, 2026-08-08; X art retired)**, max = "M" letterform (owner art; circle retired), ignite=flame-droplet, lucky=star, hp=cross) rides conventional icon semantics instead, which players arrive already knowing. Glyphs may be texture OR symbol-text (`Glyph.symbol`); symbol glyphs carry their value inline. ~~Watch-item: pips over the X's strokes~~ RESOLVED 2026-08-08: TokenIcon renders as a rich-text line (owner's call). **Intensity relocation (owner ruling 2026-08-08, ⚑ Design canonization pending):** tokens render the **glyph only, with no ×N duration (owner 2026-12-30)** — the StS pattern: a token's WORTH is build-defined, displayed once on the build side (the boost layer's stats; surface = §9 item 9), never stamped per instance. Two numbers per badge rejected as visual soup (research: Limbus corner-split considered, StS collapse chosen — fits the "UI element embraced into gameplay" pillar). Conflict for Design: crit draft's rolled-per-mark bonus dice can't relocate; reconcile (flatten mark power, or rolled marks are the pips-wearing exception). **Color-linkage principle (owner, 2026-08-07):** shape alone carries token identity; glyph color links the token to its themed system — ignite wears base-magenta because ignition keys off the base slot / red dice. Distinguishable-hue budget (~6–8 at badge size) is spent on *themes*, not identities: shapes × element colors multiplies the alphabet without new hues. **Hard readability budget (owner, matches subitizing limits): 3 co-resident glyphs is the ceiling no alphabet can beat.** The law spends 1; any future exception to the overwrite law may spend up to 3; a 4th token at one position is a redesign trigger, never a tuning problem.
- **Status: forward-spec.** Marks are unbuilt (blocked on the die-identity refactor + Design's mark-persistence ruling). Badge size/contrast on a 64px die = build-time tuning; wave-2 gets a "did untutored players read the corner grammar?" question when marks exist.

## 6. Color

- Code ground truth is the `Swatch` autoload; this section mirrors it and must be updated in the same session as any Swatch change.
- **DECIDED — unification on the neon family** (history: original palette was strict QCD-style RGB primaries; rejected on legibility/aesthetics — pure primaries on dark read as programmer art):
  1. Neon is canonical everywhere an element appears: RED→magenta, GREEN→electric lime (`B0FF00`), BLUE→cyan — dice wireframes, ANTI slot tint, VFX, all of it. `ELEMENT_COLOR` (pure RGB) retires from UI use.
  2. WHITE element: reserved, dormant (far-future "all-elements" dice idea — not designed now). `NEON_COLOR` (and `HALF`) now carry a 4th entry — ghost-white placeholder — so element-indexed lookups never go out of bounds; `from_name` gained `neon_white`. **DONE (Code Claude, 2026-06-12, `Swatch`).**
  3. Element colors appear ONLY on things that carry an element. The monster's anti is a stat attack, not an element: its chip gets neutral threat styling + the word (block/miss). This exclusivity is what makes color=element learnable.
  4. The code enum stays RED/GREEN/BLUE (no rename churn); player-facing text never names a color — icons and mode words carry meaning (required by §9.3 accessibility anyway), so the name/display dissonance never reaches players.
- Color is never the only signal: each ANTI mode also carries an icon and a written name (GDD §9.3).

## 7. Motion

Governing rule: **idle states are still; motion is spent only on uncertainty or change.** Continuous ambient motion on decision-surface objects is attention theft (playtest: the always-spinning dice cubes read as distracting).

Dice cube spin states (wireframe cube rendering kept):

- Round start: tumble → slow → land on the rolled value (roll reveal).
- Idle during planning: completely still.
- Staged swap: the dice that will reroll on commit tumbles slowly — the motion IS the "will reroll" marker (replaces a text badge). All other dice stay frozen.
- Mid-drag: light spin allowed (attention is already on it).

Future juice passes (shake, pops, halos) are bound by the same rule. A reduced-motion setting docks with the existing bloom/flash accessibility options (GDD §9.3).

**Starfield (adopted):** a full-screen starfield behind everything — stars live in the gaps, never inside an information container (slots, chips, buttons are opaque). **Baseline aesthetic: stars drift slowly *downward*** — a gentle, low-opacity ambient (read most in the empty space around/below the tray at the bottom). This constant drift is compatible with the §7 idle-still rule because that rule targets *decision-surface* objects; the starfield is background-in-the-gaps, exempt. Drift *speed* is the **tempo channel**: a slow downward crawl during planning, accelerating to a hard downward streak on the resolve beat (the one place "swoosh" is allowed), settling back to the crawl on return to planning. Docks with reduced-motion (drift → static).

### 7.2 Ownership grammar (callout fans)

Each actor visibly *holds* its row with thin callout lines in its own vital color — connection chosen over common-region after head-to-head mocks (the console-plate alternative re-created the horizontal-fence problem).

- Monster: scouter-green fan from the reticle's lower arc to each of its chips, small dot at each landing.
- Player: teal fan from the HP ring's upper arc to each column's foot.
- **Line budget: six.** These are the only standing lines allowed on screen; anything else wanting a connector must displace something.
- Color-family law (extends §6): **scouter green = facts about the monster; element neon = dice only; teal = player vitals; neutral gray-blue = player machinery.** No family ever borrows another's hue.
- Never draw arrows between a chip and a slot — the vertical relation is same-dimension pairing, not attack targeting; arrows would mis-teach.

### 7.1 Dice rendering — vanishing-point treatment (tone layer, toggleable)

All three wireframe cubes share one perspective **vanishing point at the monster's live position** (not a constant — the enemy band is elastic). Spawned from a user sketch 2026-06-12.

- **Classification: pure tone.** The pairing information is already carried by the column alignment (§4); the VP adds "aimed at the target" as flavor, so it must cost nothing in legibility. Implement behind a toggle; fallback = parallel extrusion (same depth, no asymmetry). Wave-2 fresh-eyes question: "do the dice look like they point at the monster?"
- **Geometry:** the cube is centered on its slot — the slot square is the cube's cross-section (front half toward the viewer, back half toward the VP). The slot square is fixed (touch target, ≥80px logical); **the cube shrinks to fit** including its extrusion — cubes never dictate layout. Slot squares are square, with visible gaps between columns.
- **Value label at the perceived center:** `slot_center + 0.4 × front_face_offset` along the depth axis (the bright front face pulls the perceived center forward), over a small dark backing disc so edges never cross the digit. The label stays upright always.
- **Tumble overrides aim:** a tumbling cube (roll reveal, staged reroll, drag spin) ignores the VP; it re-aims on settle. Extrusion re-aims smoothly while a cube slides columns (rotate/wrap).
- **Drag z-grammar:** picking a dice up pulls it out of the slot plane toward the viewer (front face grows); dropping sinks it back.
- **Convergence rays are never standing UI** (same law as the wrap path). At most: a sub-second commit flourish along the attack direction.
- **Optical-alignment check (user-flagged):** perspective can make true alignment *look* false — the outer cubes' inward-leaning mass may read as pinched columns even on a perfect grid. The screenshot pass judges *perceived* alignment, and the eye outranks the coordinates. Approved fixes operate on the cube only (lateral compensation inside the square, shallower depth, or the parallel fallback); slots and chips never move off the shared grid.
- §4 amendment: the per-column contribution caption sits **directly below the slot square** (moved out of the container when the value moved to the cube center; still column-aligned).

## 8. Verification protocol

Every implementation pass is checked against this spec via screenshots:

- Fixed 6-state checklist, always the same monster: planning start / mid-drag with preview / staged-uncommitted / player attack resolving / monster attack resolving / win-lose.
- Manual: snip + paste into chat. Planned: F12 debug-screenshot autoload saving PNGs into `screenshots/` (work order for Code Claude; gitignored).
Acceptance criteria — each maps to a screenshot state; Code Claude's build passes when all hold:

**Planning, idle:**
1. Zero dice motion. Nothing on screen animates while the player is thinking.
2. Monster stat chips are column-aligned with the player slots (column centers within ~10px).
3. Monster ring's surviving arc, the verdict line under its HP, the knob's deal number, and the player HP ring's dim segment all agree with `compute_outcome` for the current arrangement.
4. ANTI slot is tinted to its dice's element and names its mode in words ("evade −N their hits").
5. Menu glyph sits top-left; its hit area ≥80px despite the small glyph.

**Mid-drag:**
6. Dragged dice follows the finger with light spin; the hovered target column highlights.
7. All preview updates render above the touch point (occlusion rule) and update live.

**Staged:**
8. Staged swap: the moved dice tumbles slowly (the will-reroll marker); all other dice frozen; knob shows the `X~Y` range; strip shows "kill on N+" when a kill face exists.
9. Staged rotate: rim visibly displaced; flicking back un-stages.
10. Cancel restores the pre-stage arrangement in one tap; starting any new gesture replaces the staged move.

**Resolution:**
11. The wrapping dice arcs visibly over the row — never teleports.
12. Damage/miss/block numbers pop at the actor they hit — around the monster's ring for your hits, at the knob ring for incoming.
13. A pre-commit "kills — takes nothing" reading is never contradicted by the resolution outcome.

**Structural (any state):**
14. No hardcoded column count or positions — container-driven layout that survives N=4.
15. Layout intact from 16:9 to 21:9; only the monster panel changes height.
16. Cancel/Confirm hit areas ≥80px (visual circles may be smaller).
17. Every overlay/screen reachable during combat returns to combat in one tap (GDD §9.1 depth law).
18. The next-pattern hint is recognition-first: mode icon + word ("incoming: evade"), exactly one step ahead, no raw stat dump, and the text never names a color (§6.4).
19. Bars and arcs are proportionally truthful: bright = post-damage remainder, dim = projected loss, empty = already missing — every drawn length matches its stated number ("never lie about a number" applies to geometry, not just text; user-caught when a mock's bar contradicted its own label).
20. No full-width horizontal element crosses the column field in any state (the gaze-fence rule).
21. Ownership fans present and correct: green reticle→chips, teal HP-ring→columns, dim, six lines total, right color families (§7.2); no chip→slot arrows anywhere.

## 9. Open decisions (live list)

1. ~~Prototype validation~~ RESOLVED — all three verdicts passed; see §5.
2. ~~Deal-on-knob + thin-strip S2~~ ADOPTED — see §5. "Take" anchors at the player HP line.
3. S1 internal split: sprite/ring size vs. stat chip row (fine-tune in Godot, not blocking).
4. ~~Element color unification~~ DECIDED — see §6. (Swatch 4th-neon-entry work order DONE 2026-06-12; `ELEMENT_COLOR`→`NEON_COLOR` swap in UI display code happens with the layout build.)
5. Cancel/Confirm visual size within the cluster (hit areas solved by criterion 16; pure styling).
6. Research to-do before wave 2: play Slice & Dice (closest relative — portrait dice combat; study its intent display, unlimited pre-commit undo, information density).
7. ~~Knob discoverability = wave-2 criterion~~ RESOLVED BY SUPERSESSION 2026-07-06: the flick is retired before wave-2 ever tested it (§5 input rework — tap-tap promoted for swap, drag became rotate). Replacement wave-2 question: do untutored players discover *tap-tap = swap* and *drag = rotate*, and does drag-for-rotate fight the drag-for-swap convention they bring from other games?
8. Demand-hint visual form (T4): icon chip vs. pattern-type halo. Halo path is blocked by the Godot 4.6 RichTextEffect outline gotcha (CLAUDE.md); icon chip is the safe default.
9. **Run-time effect surfaces — placement undecided (parked by owner 2026-08-05).** Where do live effects display in combat: the vessel manifest (live mods aboard, P/S-typed — supersedes the old "relic dock" framing per GDD §8.1), status durations (swap_lock's remaining turns), relic state (cooldowns/charges — currently a debug phase-label strip)? Note: if Design canonizes statuses as positional tokens (see 2026-08-05 HISTORY flag), part of this question dissolves into the §5.1 corner grammar. Candidates when unparked: top strip, side rail, tray-adjacent.
10. **Scouter: convey absolute max-HP on the ring.** A normalized ring can't distinguish max-10 from max-20 (both = a full circle), yet total HP matters for kill planning. Candidates: (a) HP-quantized reticle ticks — tick count/density = max HP (reuses the scouter's existing ticks; my lean); (b) ring radius/thickness scales with max HP (bigger monster = bigger ring; costs layout stability); (c) fixed degrees-per-HP so arc length = absolute HP (needs a cap / overflow ring). Affects `RadialBar._draw`. Undecided.

## Changelog

- 2026-08-05 — §5.1 added (Code, owner's design): mark corner grammar — die-mark top-right riding the Dice control, slot-mark bottom-left on the slot frame; diagonal opposition load-bearing for the alignment read; badges carry values. Forward-spec (marks unbuilt). Same session: DiceSlot gained a separate SubTextLabel (role above the die, subtext below — was one combined label).
- 2026-08-07 — role labels tinted (Code, user-directed): Base/Mult/Anti labels on player slots + monster chips wear their home-column neon (magenta/lime/cyan, from Swatch.NEON_COLOR[role]). Borderline vs §6's "element colors only on element-bearing things" — justified as home-mapping teaching; revisit if wave-2 misreads label color as die color.
- 2026-08-07 (later still) — role-tinted furniture borders (Code, user-directed): player slot Outliners + monster chips (which gained borders) wear `Swatch.frame_tone(NEON_COLOR[role])` — darkened 0.5, hue kept. Third color tier now explicit: pure neon = geometry/halos · `frame_tone` = furniture borders · `text_neon`/`text_tone` = fonts. Chip styles are now script-built (mirrors Outliner); legacy chip self_modulate values neutralized in code.
- 2026-08-07 (later) — §6 text-tone law (owner's finding, eyeball-tuned): full neon vibrates as FONT color — label text wears `Swatch.text_neon(index)` (neon lerped toward white by `TEXT_TONE_AMOUNT`: **magenta 0.95, lime/cyan 0.85** — magenta reads hotter at equal saturation, owner-observed, perceptually real); `text_tone()` = generic 0.85 for arbitrary colors; pure neon stays for borders/halos/geometry. Role labels converted.
- 2026-08-05 (later) — §5.1 extended (Code, owner's rulings): ONE icon per corner as game law (newer overwrites; stacking relocates into the alignment game; overwrite-as-dispel on enemy positions; ⚑ Design canonization + random-proc sub-ruling pending) + superposition-tolerant glyph alphabet (topology classes; closed=container-with-value, stroke=transform).
- 2026-07-06 — §5 INPUT REWORK (Code, user + Design call): swap = tap-tap (first-tapped rerolls), rotate = drag a die onto any slot, knob = display-only. Flick retired untested-by-wave-2; open item 7 resolved by supersession; flick-dependent bullets + §8 criteria 9–10 flagged for a reconciliation sweep. New gestures need on-device revalidation.
- 2026-07-06 — §5 wrap animation built (Code, user-directed): rotate now animates as a FLIP flight — dice slide one column, the wrapper arcs over the row. Debt line rewritten as as-built.
- 2026-07-02 — §7 starfield refined (Code, user-directed): added the baseline aesthetic — stars **drift slowly downward** (gentle ambient, densest in the empty space at the bottom/tray). Reconciled with the idle-still rule (starfield is background-in-the-gaps, exempt) and folded into the existing tempo channel (planning = slow crawl → resolve = downward streak).
- 2026-06-12 — staring-phase finalization (UI Claude, all user-driven): S2 strip + HP bar abolished (gaze-fence rule, criterion 20); verdict docked under monster HP; player HP = knob ring; knob dial affordance restored (grip ticks + orientation notch); full-screen starfield adopted (tempo channel); §7.2 ownership fans (connection beat console-plate in head-to-head); chips snug above slots; slime sky-centered; criteria 3/12 updated, 20–21 added.
- 2026-06-12 — §7.1 added (UI Claude): vanishing-point dice rendering (user idea) — VP at live monster position, slot-centered shrink-to-fit cubes, label at perceived center, tumble-overrides-aim rule; classified pure tone (pairing info already carried by §4 column alignment — user's call), toggleable w/ parallel-extrusion fallback + wave-2 fresh-eyes question. §4 caption moved below the slot square.
- 2026-06-12 — §6 mirror sync (Code Claude): `Swatch.NEON_COLOR` + `HALF` gained the 4th (ghost-white/WHITE) entry, `from_name` gained `neon_white` — the §6.2 work order is built. `ELEMENT_COLOR`→`NEON_COLOR` swap in UI display scripts deferred to the layout build.
- 2026-06-12 — coherence pass (UI Claude): T4 lookahead made recognition-first per GDD §6.1 (criterion 18 added; demand-hint form = open item 8); T3 badge staleness fixed (tumble, matching Fable's §5 fix — reviewed and approved); T1 updated for adopted deal-on-knob (staging-as-preview supersedes ghost previews); zone table S2 → thin strip (adoption consequence, was stale); knob-discoverability wave-2 criterion logged (open item 7); GDD §9 reduced to laws + pointers.
- 2026-06-11 — §6 DECIDED: neon family canonical (RGB primaries retired from UI; WHITE reserved-dormant, 4th NEON entry required defensively; element colors only on element-bearing things; player text never names colors). Status → READY FOR BUILD.
- 2026-06-11 — all prototype verdicts passed (knob, wrap, deal-on-knob); deal-on-knob + thin-strip S2 adopted; §8 acceptance criteria written (17 items); status → VALIDATED; sole blocker = §6 color unification.
- 2026-06-11 — created: canvas, hierarchy, zone map, column spine, object model (fixed zones / moving dice), staging, verification protocol. Input mechanic left open.
- 2026-06-11 (later) — input mechanic working direction: player wheel (knob = rotate handle, dice = swap handles) + monster scouter reticle as its wheel; matched-angles rule replaces column alignment; two-vertices-up orientation. Conditional on knob passing the phone-prototype thumb test. Row candidates archived.
- 2026-06-11 — added §7 Motion: idle = still, motion only for uncertainty/change; dice spin states (roll reveal / frozen idle / staged-reroll tumble replaces the will-reroll text badge / light drag spin).
- 2026-06-11 — menu address (S0 left corner), visual-vs-hit-size rule, depth rule citation (canonical in GDD §9.1), Slice & Dice research to-do.
- 2026-06-11 — S3/S4 merged into one tray cluster (HP → dice row → knob, Cancel/Confirm flanking); tight-grouping rule added; wrap path declared animation-only; open list refreshed (touch-size violation on Cancel/Confirm flagged).
- 2026-06-11 (later still) — superseded by **row + knob**: dice row restores the column spine; knob below the row rotates it, Cancel/Confirm flank the knob (commit question resolved); scouter reticle kept as monster presentation; wrap animation flagged as design debt; deal-on-the-knob + thin-strip S2 proposed for prototype. Full wheel archived.

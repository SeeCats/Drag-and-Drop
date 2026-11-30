# Art & Color Direction — neon lineart on the void (canon 2026-09-06)

> **Author:** Design Claude + owner (owner rulings + owner-validated experiments, 2026-08-30→09-06).
> **Status: canon.** Consolidates the art/palette doctrine developed across the lineart experiments,
> the palette sessions, and the single-hunter pivot. The in-build screenshot of 09-06 (one hunter,
> two chip rows, wireframe Mark) is the reference implementation. Supersedes: the filled-silhouette
> +halo grammar of ui-spec v2 §1/§4 (palette values below replace v2 §4), the three-girl wing-panel
> display, and the marker-weight stroke spec. History note: **this style predates every fiction**
> (it was the first art idea of the taoist-era project) — constraints chose it, not theme; do not
> discard it in a future rework for fiction reasons.

## 1. The style

**Neon lineart on the void.** Figures are open contours — tapered flowing strokes of light on
near-black; interiors are void (no fill). The hair (or equivalent signature mass) is the one solid
color shape. Glow halo does the width's work: thin elegant cores stay legible because the halo
carries the footprint. Economy of line: a figure is ~15–20 strokes; **the gaps are load-bearing**
(deliberate contour breaks, ma/間). Ink-painting logic with neon as the ink (liubai — the emptiness
draws).

- **Skill/labor economics (why this style, recorded):** skill-intensive, labor-light — front-loads
  cost into judgment, amortizes across every asset; the one art economy a solo systems-dev can
  afford. Spiro/BSpline splines substitute for stroke discipline (curvature-continuous = fair by
  construction); DesignDoll substitutes for anatomy (trace both sides of a limb → intervals
  inherited, not invented); the blur test substitutes for interval judgment.
- **Commission fallback** stands if the hunter needs the last 20%: tiny scoped job (one figure,
  a few poses, vector delivery, hair as separate path, work-for-hire commercial license).

## 2. Stroke & spacing laws (hard constraints)

Authoring canvas 390×642, display ≈ half scale. All numbers are screen-px at 1080p.

1. **Core widths:** body contours 2–2.5px average (master 4–5px). Bold accents up to 3–4px.
2. **Taper floor: never below ~1.5px on screen (3px master).** Tapers-to-zero sparkle in motion.
3. **Anything under a fold/scale animation gets ~2× width** (cos-compression thins lines).
4. **Minimum line-to-line gap ≥ ~10px** at 3px core + 3px blur — halos merge below that; exceptions
   only at deliberate fusion points (touch reads, not mud). **Blur test** before accepting any
   composition: gaussian ~4px preview = what the glow will do; whatever merges there, merges live.
5. **Never perfectly parallel:** contours converge slightly toward extremities.
6. **Import at 2× and filter down**; per-display-size stroke variants — never scale combat art
   down for cards. Small sizes (≤96px): thick-line variant or signature-mass-only mark; 64px =
   silhouette + color mass only, don't fight it.
7. **Glyph zones stay clear:** any numeral region keeps ~50px of clean void; frame it, never pad it.

## 3. Allegiance grammar (the moral line-language)

- **Curvature is allegiance:** hunter = smooth, tapered, continuous, hand-shaped curves; daemons =
  segments, facets, hard corners, machine geometry. (The entire straight-line neon canon —
  Rez/Geometry Wars/Tempest — is the *enemy side's* reference library; the curved side is ours
  alone. Shape-language + bouba/kiki grounding.)
- **Motion obeys shape:** hunter = eased/arced tweens; daemons = linear/stepped/snapped.
- **⚑ Second axis, choose deliberately (from the 09-06 screenshot): filled vs hollow** — the
  placeholder Mark reads as solid mass vs the hunter's open contour. Candidate law: enemies are
  filled/solid, the hunter is open light. Pin with the first real daemon art; either way the enemy
  never wears clean white — hue separation minimum.
- **Omission grammar (the anti-AI-tell rules):** omissions must read as pattern, not noise —
  (a) identical omission grammar across all poses; (b) lines never end at joints — taper out
  mid-contour; (c) silhouette stays complete even when lines are sparse; (d) hands: full omission
  via taper, never partial fingers; (e) **draw-on spawn animation** (strokes visibly drawn in
  order) is the intent-proof and the diegetic render fiction — the System draws its hunter.
- **AI reference law (standing):** generated images are reference only — study, never trace,
  never ship, never vector-base. Generated-then-edited is still Steam-disclosable; the
  "human-made" store line is a paid-for asset. Keep it.

## 4. Palette — softer retro-neon (supersedes ui-spec v2 §4 values)

Working convention: **HSL** in discussion; **pick/verify in HPLuv** (equal HPLuv S = true
equal-chroma across hues; HSLuv/HSL S is percent-of-gamut and lies across hues — measured 08-31:
matched-HSLuv trio differed ~50% in real chroma). Named colors:

| Name | Hex | HSL | Role |
|---|---|---|---|
| **Bubblegum** | #d58eb0 (parity-adjusted) | ~H330 S47 L70 | RED/BASE element family |
| **Matcha** | #a3a865 | ~H62 S27 L53 | GREEN/MULT element family |
| **Surf** | #48b2b9 | ~H184 S44 L50 | BLUE/ANTI element family |
| **Scouter Green** | #3fae6a | H143 S47 L46 | the System's exclusive channel + world family |
| **Deep Sea** | #2b6362 | H180 S39 L28 | mid-ground panel tone (between void and neon) |
| Laser Magenta / Pure Cyan / Electric Lime | #ff00ff / #00ffff / #b0ff00 | ceilings | **flash states only** |

Laws:
1. **Saturation-headroom law: idle wears the soft set; action flashes the ceiling.** Base palette
   lives mid-saturation so emphasis has somewhere to go — procs/crits/alerts step UP. Never spend
   the ceiling at idle. ("Wear Bubblegum, flash Laser.")
2. **Green-teal is the world's tonal family by design** (the System's medium — crowding there is
   coherence, not error). Figure-vs-world separates by **lightness, not hue** (equiluminant
   boundaries mush — keep world greens dim-L, foreground bright-L).
3. **Element identity now lives on the DICE/chips** (post single-hunter pivot), plus dedicated
   accents. Equal-chroma parity (HPLuv) applies to the three element colors as a set.
4. **Ramps are Ostwald shadow series:** variants (dim/lit/strained/hover) hold hue +
   saturation-character and slide lightness — one pigment under different light; Godot modulate
   (multiplicative) is shadow-series-correct by construction. World depth gradations = one shadow
   series of the world hue.
5. **White = energy/verdict numbers; hue = identity** (carried from v2). Triadic spacing of the
   element trio (~110–140° gaps) is retained deliberately (harmony + discriminability).
6. **Gradient-along-stroke** (white-hot core → identity hue at ends) is legal and applied
   **engine-side** (Line2D gradient / shader; never baked in SVG) — animatable state channel.
   Idle = single-hue gradients only; **two-hue blends reserved as the cross-family effect grammar**.

## 5. Case-study anchors (design-lineage shorthand)

Vib-Ribbon (line-figure character; line-degradation as state feedback — parked idea worth stealing),
Rez (wireframe cyberspace legitimacy + descent abstraction), Limbo (silhouette emotion),
Thomas Was Alone (character floor is below n=15 strokes), Geometry Wars (hue discipline in chaos),
Genesis Noir (the premium ceiling of this exact style), Balatro (dark+neon sells on Steam now).
Warning anchor: the neon-geometry glut — generic glowing shapes on black are scroll-past; the
**figure work is the sole differentiator** and gets the project's best hours.

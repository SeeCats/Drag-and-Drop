# Combat UI Spec — Branch 5 ("type scale + rhythm")

Source: `Combat UI Solo (branch 5).dc.html` · Canvas 1920×1080 · 2026-12-08

Branch 5 is branch 4 with two fixes. All text now uses one 4-step type scale, and the midfield (mark dice, preview, player dice) follows one spacing rule. The midfield also sits 120px lower than in branch 4.

Positions are canvas px, top-left origin. On a landscape phone (about 844×390 pt) multiply by 0.44.

---

## 1. Layers (back → front)
1. Void fill `#000000`.
2. Vignette toward the mark.
3. Stars, two tiled patterns, each drawn twice (blurred glow pass, then crisp pass).
4. Hunter body art, then hand art.
5. Mark art.
6. HP plates.
7. Mark dice row and its labels.
8. Preview (Deal / Take) with ✕ and ✓.
9. Rotate chevrons, then the player dice row and its labels.
10. Round label and the resolution flash.

## 2. Void
Unchanged from branch 3.

| Item | Value |
|---|---|
| Base | `#000000` |
| Vignette "toward the mark" (default) | radial, centre 74% / 30%, r 70% · `#0e1218` @0 → `#080a0e` @0.5 → `#030405` @1 |
| Stars, out of combat | dim `#9fc4ff`, bright `#c2d8ff` |
| Stars, in combat | dim `#ff9fa5`, bright `#ffc9cd` |
| Star glow | Gaussian blur 2.2, layer opacity 0.8, under the crisp pass |
| Pattern tiles | 330×290 and 470×410 (the second offset by 90, 40) |

## 3. Type scale
Font is Alegreya Sans. Every text element uses one of four sizes.

| Step | Size | Weight | Used for |
|---|---|---|---|
| Caption | 26 | 400 (round label 600) | slot labels, TIER 1, round label, `M` token |
| Body | 32 | 600 (badge 400) | names, HP numbers, `+1` badge |
| Title | 40 | 400 (flash 700) | Deal / Take, ✕ ✓ ‹ ›, dice prefix glyphs, resolution flash |
| Display | 72 | 400 | dice numerals |

- **Caption style:** uppercase, letter-spacing 4px, line-height 1. The round label is the one sentence-case caption.
- **Phone sizes:** 26 → 11.4 pt, 32 → 14 pt, 40 → 17.6 pt, 72 → 32 pt.

## 4. Characters
| Asset | Position | Size | Notes |
|---|---|---|---|
| Hunter (`player-final.svg`) | left 0, bottom 0 | height 656 | |
| Hand (`hand.svg`) | left 0, bottom 0, then `translate(100px, 40px) scale(0.8)` | height 656 | Scale origin 562, 576 |
| Mark (`monster2.svg`) | left 1517, top 150 | width 280 | Placeholder |

## 5. HP plates
Both plates are identical in size and type.

| | Hunter | Mark |
|---|---|---|
| Anchor (top-left) | 40, 313 | 1440, 40 (right edge 1880) |
| Width | 440 | 440 |
| Name | "Hunter" · Body 32 / 600 | "The Mark" · Body 32 / 600, then "TIER 1" |
| HP number | right end of the name line · Body 32 / 600 | same |
| Bar | 440 × 8, radius 4, 10px under the name line | same |
| Max HP | 20 | 24 |

**TIER 1:** Caption 26 / 400, uppercase, letter-spacing 4px, opacity 0.7, 8px left gap after "The Mark".

**Colours:** text `#74b890` · fill `#3fae6a` · pending loss `#1d4a2f` · track `rgba(63,174,106,.12)`.

**HP number format:** `20/20` with nothing staged, `20 → 14` while a move is staged. The pending-loss segment shows the same drop.

## 6. Midfield
The midfield is one block. All its parts move together.

### Spacing rule
- **Die → its label:** 8px.
- **Between groups** (mark labels → preview → player dice): 40px.

| Block | Top | Bottom | Height |
|---|---|---|---|
| Mark dice (visible die) | 382 | 502 | 120 |
| Mark labels | 510 | 536 | 26 |
| Preview | 576 | 680 | 104 |
| Player dice (visible die) | 720 | 840 | 120 |
| Player labels | 848 | 874 | 26 |

The block spans y 382–874 and leaves 206px below it.

### Columns
All columns centre on x 960.

| | Base | Mult | Anti |
|---|---|---|---|
| Centre x | 730 | 960 | 1190 |
| Label box | 655–805 | 885–1035 | 1115–1265 |

- **Spacing:** 230 between centres.
- **Die size:** 138 box scaled 0.87, about 120 on screen. Mark and player dice are the same size.
- **Die centre y:** mark 442, player 780.

### Dice
- **Numeral:** Display 72 / 400, nudged up 8px, white with a `0 0 12px rgba(0,0,0,.9)` shadow.
- **Prefix glyph:** Title 40 at opacity 0.85. `+` base, `×` mult, `−` anti.
- **Die art:** opacity 0.8, inset 3px.
- **Motion:** bob 6px, periods 5–9.2s, staggered delays. No rotation.
- **Selected die:** 3px ring plus 30px glow in the die's colour.
- **Mark row:** one pattern, always Base, Mult, Anti. Current pattern cyan +2, lime ×3, magenta −4.

**Labels** are coloured by slot type.

| Slot | Colour |
|---|---|
| BASE | `#e480e2` |
| MULT | `#8dbe31` |
| ANTI | `#1bc2ca` |

**Die colours**

| Die | Colour | Roll |
|---|---|---|
| Magenta | `#e480e2` | 2–4 |
| Lime | `#8dbe31` | 1–6 |
| Cyan | `#1bc2ca` | 1–4, best of two |

### Status tokens
| Token | Applies to | Placement | Size |
|---|---|---|---|
| `+1` | the die | 26px off the die's right edge, 12px down | Body 32, white |
| `M` (max) | the slot | beside the MULT label | Caption 26 |

### Preview and actions
| Item | Value |
|---|---|
| Box | x 560–1360, y 576–680, contents centred vertically |
| Deal / Take | Title 40 / 400, letter-spacing 2px, line-height 1.15, 12px between lines, white, centred on x 960 |
| Format | `Deal 4 × 3 = 12`, `Take 2 × 3 = 6` |
| Reduced numbers | only the final number, in red `#cf6679` |
| ✕ Cancel | left end of the box · Title 40 `#cf8a8a`, hover `#f0b9b9` |
| ✓ Commit | right end of the box · Title 40 `#54c47f`, hover `#c9ece6` |

### Rotate chevrons
`‹` at x 576 and `›` at x 1280, top 746, each 64×68, centred on the player dice (y 780). Title 40, `#8d97a3`, hover `#e6eaef`.

## 7. Chrome
- **Round label:** "Planning · Round N" at 40, 40 · Caption 26 / 600 · `#5d6874`.
- **Resolution flash:** centred, top 180 · Title 40 / 700.
  - "Mark terminated" in `#8fd9ad`.
  - "Link lost — jacked out" in `#cf8a8a`.

## 8. Interaction
Unchanged from branch 3.

- **Swap:** tap one die, then another. They swap and the first die re-rolls.
- **Rotate:** `‹` / `›` cycles all three dice. Nothing re-rolls.
- **Cancel:** reverts the staged move.
- **Commit:** resolves the turn.
- One staged move at a time.
- **Anti:** the colour of the die in ANTI picks which opposing slot it reduces. The mark's ANTI works the same way against you.

## 9. Toggles (prototype only)
| Toggle | Options | Default |
|---|---|---|
| Void colour | pure / green / blue / violet / red black | pure black |
| Vignette | off / centered / toward the mark | toward the mark |
| Star colour | blue / red / green / white | blue |
| Halo strength | off / soft / neon | off |
| Show midfield / preview / dice | on / off | on |
| Midfield drop (px) | 0 / 40 / 80 / 120 / 160 / 200 | 120 |

All y values in §6 assume the default drop of 120.

## 10. Changes from branch 4
- 13 font sizes reduced to 4 (§3).
- The HP plates match. Bars were 420×8 and 446×9, now both 440×8.
- The Mark plate moved to the 40px top margin.
- "tier 1" (15px italic) is now a TIER 1 caption.
- The preview no longer overlaps the player dice. Midfield gaps follow §6.
- The midfield moved down 120px.

## 11. Open items
- **Label vs die colour:** labels keep the slot colour while the die in the slot changes colour, so a lime die can sit over a magenta BASE label.
- **Mark dice placement:** the row sits in the centre, far from the Mark.
- **Commit button:** ✓ is a bare glyph with less weight than the preview text.
- **Touch targets:** ✕ ✓ ‹ › are about 25–30 pt on a phone, under the 44 pt minimum.
- **Hand and Mark art:** placeholders.

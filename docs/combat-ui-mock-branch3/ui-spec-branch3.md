# Combat UI Spec — Branch 3 ("level, no tilt")

Source: `Combat UI Solo (branch 3).dc.html` · Canvas 1920×1080 · Exported 2026-12-07

Branch 3 is the plain, level version: no tilt, no perspective, and no slot art. The hunter is bottom-left, the mark is top-right, and each side's dice float near its owner.

---

## 1. Layers (back → front)
1. Void fill: pure black `#000000`.
2. Vignette: a radial lift toward the mark (see §2).
3. Stars: two tiled patterns, each drawn twice (a blurred glow pass, then a crisp pass).
4. Hunter body art, then hand art.
5. Mark art.
6. HP plates.
7. Mark dice row (z above the mark art).
8. Preview (Deal / Take) with ✕ and ✓.
9. Rotate chevrons, then the player dice row.
10. Round label and the resolution flash.

## 2. Void
| Item | Value |
|---|---|
| Base | `#000000` |
| Vignette "toward the mark" (default) | radial, centre 74% / 30%, r 70% · `#0e1218` @0 → `#080a0e` @0.5 → `#030405` @1 |
| Vignette "centered" (alt) | centre 50% / 48%, r 62% · same three stops (mid stop @0.55) |
| Stars, out of combat | dim `#9fc4ff`, bright `#c2d8ff` |
| Stars, in combat | dim `#ff9fa5`, bright `#ffc9cd` |
| Star opacity | 0.28–0.50 per star |
| Star glow | Gaussian blur 2.2, layer opacity 0.8, under the crisp pass |
| Pattern tiles | 330×290 and 470×410 (the second offset by 90, 40) |

Rule: stars are blue when not in combat and red during combat. The black itself stays neutral; the stars carry the temperature.

## 3. Characters
| Asset | Position | Size | Notes |
|---|---|---|---|
| Hunter (`player-final.svg`) | left 0, bottom 0 | height 656 | |
| Hand (`hand.svg`) | left 0, bottom 0, then `translate(100px, 40px) scale(0.8)` | height 656 | Scale origin 562, 576 (the wrist). Placeholder until it's redrawn. |
| Mark (`monster2.svg`) | left 1517, top 150 | width 280 | Centred under its HP bar. Note for later: the mark should face slightly left. |

The halo is off by default. Soft and neon options are kept for testing.

## 4. HP plates
| | Hunter | Mark |
|---|---|---|
| Anchor | left 40, top 313 | left 1434, top 44 (right edge at 1880, 40px margin) |
| Name | "Hunter" · 24px / 600 | "The Mark" 26px / 600, followed by "tier 1" 15px italic |
| HP number | top-right, same line as the name · 21px | same placement · 22px |
| Bar | 420 × 8, radius 5 | 446 × 9, radius 5 |
| Max HP | 20 | 24 |

The mark plate is scaled to about 0.85× of the hunter's to suggest depth.

**Text colour:** `#74b890` for names and numbers.

**Bar colours:**
- Fill: `#3fae6a`
- Pending loss: `#1d4a2f`
- Track: `rgba(63,174,106,.12)`

**HP number format:** `20/20` when nothing is staged; `20 → 14` while a move is staged. The pending-loss segment shows the same drop on the bar.

## 5. Dice
### Player row: BASE / MULT / ANTI
| | Base | Mult | Anti |
|---|---|---|---|
| Centre x | 537 | 734 | 931 |
| Centre y | 784 | 784 | 784 |

- **Size:** 138 box scaled to 0.9, so about 124 on screen.
- **Spacing:** 197 between centres.
- **Placement:** the mult die sits over the palm.
- **Numeral:** 69px / 400, nudged up 8px. The prefix glyph is 41px at opacity 0.85: `+` for base, `×` for mult, `−` for anti.
- **Die art:** opacity 0.8, inset 3px.
- **Labels:** top 886.
- **Rotate chevrons:** `‹` at x 401 and `›` at x 1003, y 750. Each is 64×68 at 40px, colour `#8d97a3`, hover `#e6eaef`.

### Mark row: BASE / MULT / ANTI
| | Base | Mult | Anti |
|---|---|---|---|
| Centre x | 1486 | 1657 | 1828 |
| Centre y | 720 | 720 | 720 |
| Die (current pattern) | cyan +2 | lime ×3 | magenta −4 |

- **Size:** 102 box.
- **Spacing:** 171 between centres.
- **Numeral:** 51px, prefix glyph 31px.
- **Labels:** top 807.
- **Order:** the mark has exactly one pattern row, always in Base, Mult, Anti order.

### Shared
**Labels:** 14px / 400, letter-spacing 4px, uppercase, coloured by slot type:

| Slot | Label colour |
|---|---|
| BASE | `#e480e2` |
| MULT | `#8dbe31` |
| ANTI | `#1bc2ca` |

**Die colours:**

| Die | Colour | Roll |
|---|---|---|
| Magenta | `#e480e2` | 2–4 |
| Lime | `#8dbe31` | 1–6 |
| Cyan | `#1bc2ca` | 1–4, lucky (best of two rolls) |

**Motion:**
- The dice bob 6px with periods between 5 and 9.2s, each offset by a different delay.
- The dice do not rotate.

**Slots:**
- No slot ellipses on either side; the art still exists but is hidden.

**Selected die:**
- A 3px ring plus a 30px glow, both in the die's colour.

### Status tokens
Statuses don't stack, and dice and slots each carry their own.

| Token | Applies to | Placement | Size |
|---|---|---|---|
| `+1` | the die | just off the die's top-right corner | 26px, white |
| `M` (max) | the slot | beside the MULT label | 26px |

## 6. Preview and actions
| Item | Value |
|---|---|
| Deal line | centred on x 960 (box 710–1210), top 470 |
| Take line | same column, top 530 |
| Type | 32px / 400, letter-spacing 2px, white |
| Format | `Deal 4 × 3 = 12` and `Take 2 × 3 = 6` |
| Reduced numbers | Show only the final number, in red `#cf6679` (for example, 5 − 3 is shown as a red **2**). No subtraction is written out. |
| ✕ Cancel | left 695, top 493 · 30px `#cf8a8a`, hover `#f0b9b9` |
| ✓ Commit | left 1158, top 490 · 36px `#54c47f`, hover `#c9ece6` |
| Button style | glyph only, no box |

**On a kill:** there is no preview message. The mark glitches instead (implemented in code).

## 7. Chrome
- **Round label:** "Planning · Round N" at 40, 40 · 13px / 600 · `#5d6874`.
- **Resolution flash:** centred, top 180 · 34px / 700.
  - "Mark terminated" in `#8fd9ad`.
  - "Link lost — jacked out" in `#cf8a8a`.

## 8. Type
- **Font:** Alegreya Sans (400 / 500 / 700, plus italic). Chosen to be minimal with a slight stroke-width variation.
- **Case:** sentence case everywhere except the slot labels, which are uppercase and letter-spaced.

**Size hierarchy:**

| Size | Element |
|---|---|
| 69 | player dice numerals |
| 51 | mark dice numerals |
| 32 | preview |
| 24 / 26 | names |
| 21 / 22 | HP numbers |
| 14 | slot labels |
| 13 | round label |

## 9. Interaction
- **Swap:** tap one die, then another. The two swap and the die you picked up first re-rolls.
- **Rotate:** `‹` / `›` cycles all three dice. It's safe: nothing re-rolls.
- **Cancel:** reverts the staged move.
- **Commit:** resolves the turn.
- Only one staged move at a time. A new swap or rotate replaces the previous one.

**Anti counters by colour:**
- The colour of the die in your ANTI slot picks which of the mark's slots it reduces, by matching colour.
- The mark's ANTI die works the same way against your matching slot.

## 10. Toggles (prototype only)
| Toggle | Options | Default |
|---|---|---|
| Void colour | pure / green / blue / violet / red black | pure black |
| Vignette | off / centered / toward the mark | toward the mark |
| Star colour | blue / red / green / white | blue |
| Halo strength | off / soft / neon | off |
| Show midfield | on / off | on |
| Show preview | on / off | on |
| Show dice | on / off | on |

## 11. Open items
- **Hand art:** redraw. The current hand is the old drawing, scaled and moved into place.
- **Mark art:** a placeholder. The final mark should face slightly left.
- **Player dice vs. the hunter:** the row still reads as sitting beside her rather than coming from her hand.

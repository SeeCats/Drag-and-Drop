# Combat UI — Branch 6 "Party" (PC 1920×1080) — handoff to Code

Source: owner's Claude Design canvas, page `Combat UI Party (branch 6)`, 2026-12-20.
Mock: `Combat UI Party branch 6.html` in this folder (playable: swap, rotate, ✕/✓). It loads its art from `placeholder-art/`.
Proposed home: `docs/combat-ui-mock-branch6/`, replacing ui-spec.md §2 (Branch 5) as the layout of record once the owner confirms.

## 0. What this is
The combat screen redrawn for a **party of three**. Each die is drawn as a girl: Maggie = RED, Emma = GREEN, Cindy = BLUE. Swapping or rotating dice moves the girls between the three stations (BASE / MULT / ANTI).
The resolver and the round flow are untouched. This is a presentation change on top of the same three dice.
The dormant three-girl pipeline (`combat/pc_legacy/`, `assets/girls/`) may be worth checking before building anything new.

## 1. Owner rulings in this pass
- Three girls, spaced so each reads on her own (no overlap). Centre of the screen stays open for combat effects.
- The decision lives in a **bottom band**: Deal / Take with ✕ (left) and ✓ (right). Cancel-left / confirm-right on every screen.
- **Monster defends with armour only.** Its three readouts are BASE, MULT, ARMOUR. (Rules change → design lane / GDD should canonize it.)
- Reading rule: a girl on ANTI reduces the monster number whose caption has her colour (magenta → BASE, lime → MULT, cyan → ARMOUR). This is the existing anti-type rule, now taught by colour.
- **Colour means a die's element.** Crew numbers and their signs take the girl's colour. Monster numbers are white. Any number cut by ANTI turns red, armour included.
- Tokens are white. A die token (e.g. `+1`) is a subscript at the number's bottom-right and travels with the girl. A slot token (`M`) sits after its station's caption and stays with the station.
- Numbers use **lining figures**. Alegreya Sans defaults to old-style digits, which made the signs sit off-centre. Check what the Godot font does.
- Rotate arrows sit at the number row, just outside the crew.
- HP plates sit low, in the bottom band with the verdict, not under the feet.

## 2. Layout (screen coordinates)

Horizontal, mirrored around x 960, both sides on a 240 pitch.

| Side | Centres | Notes |
|---|---|---|
| Crew | 280 / 520 / 760 | BASE / MULT / ANTI; ANTI is the front rank, nearest the monster |
| Monster | 1160 / 1400 / 1640 | its BASE / MULT / ARMOUR readouts; body 1120–1680 |

Vertical.

| Row | y | Contents |
|---|---|---|
| Round label | 40–66 | "Planning · Round N", 26px, top-left at x 40 |
| Caption | 164–196 | 26px, letter-spacing 3, slot colour |
| Number | 204–276 | 72px, sign 40px centred on the digit |
| Rotate ‹ › | 208–272 | 40 × 64 at x 152 and 848, grey `#8d97a3` |
| Figures | 300–700 | girls scaled to 340 head-to-feet, feet on the floor; monster 560 × 400, bottom-aligned |
| Floor | 700 | |
| HP plates | 812–852 | 440 wide, crew 300–740, monster 1180–1620: name 26px (80% opacity) + number 26px bold, 8 gap, 6px bar |
| Verdict | 914–1018 | Deal / Take 40px centred on 960; ✕ 682–746 and ✓ 1174–1238, 64 × 64, at 934–998 |

Spacing rule: 8 inside a group, 24 between groups, measured from visible edges.

## 3. Type and colour
- Type scale 26 / 32 / 40 / 72 only.
- Slot colours (captions): BASE `#e480e2`, MULT `#8dbe31`, ANTI / ARMOUR `#1bc2ca`. Die colours use the same three.
- Reduced: `#cf6679`. HP text `#74b890`, bar `#3fae6a`, pending loss `#1d4a2f`.
- ✕ `#cf8a8a` on `#963b56` border; ✓ `#8fd9ad` on `#4e9b6f` border.
- Girls get a soft glow in their element colour; selected girl gets a stronger one.

## 4. Interaction (as in the mock)
Click a girl, then another: they swap stations. Rotate moves all three one station. ✕ reverts, ✓ commits. One staged move.

## 5. Placeholder art
- `ref-r.png` / `ref-g.png` / `ref-b.png` stand in for the girls. They are **another artist's work**: keep them out of the public GitHub repo (git-ignore the folder or keep it local).
- `monster-wide.svg` is an original placeholder and is fine to commit.
- Each girl image is fitted by its own numbers (image height, head-top y, feet y, torso-centre x) so every girl is 340 head-to-feet with feet on the floor. Final art will be the owner's slim neon line-art; the centres stay, the figures just get narrower.

## 6. Prototype leftovers (not canon)
Roll ranges, monster stats (2 / 3 / 4, 24 HP), crew HP 20, the TIER caption (Branch 5 adoption ruled "no TIER caption"), and the mock's exact reroll behaviour. Rules live in the GDD.

## 7. Open for Code to check
- Names for any new scenes, nodes or signals go through the naming gate.
- Station markers on the floor were removed; only captions show roles. Confirm with the owner whether swaps read clearly without them.
- When a swap changes the preview, the verdict sits far below the numbers. A short highlight on the Deal / Take line may be needed; test first.
- Default Godot font vs Alegreya Sans: the spacing was tuned on Alegreya.

# Title screen (PC 1920×1080) — handoff to Code

Source: owner's Claude Design canvas, page `Title screen`, 2026-12-23.
Mock: `Title screen.html` in this folder (open in a browser; art loads from `art/`).
Proposed home: `docs/title-screen-mock/`.

## What it is
The first screen of the game. The owner's hunter drawing sits bottom-left, the title top-right, and a single GAME START button under the title. Nothing else on screen.

## Layout

| Element | Position | Notes |
|---|---|---|
| Background | full screen | black void, the out-of-combat BLUE starfield (same two star patterns and glow pass as combat), vignette centred toward the title (72% / 30%) |
| Hunter | anchored bottom-left (0, 1080), height 820 | `player-final.svg`, plus `hand.svg` on the same anchor with `translate(125, 50) scale(0.8)` around (702, 720) — the same overlay as Branch 4/5 combat, scaled ×1.25 |
| "K CUP" | right edge at x 1840, top 200 | 32px, `#74b890`, letter-spacing 12, 85% opacity |
| "DAEMON HUNTER" | right-aligned, 16 below | 96px, weight 500, white, letter-spacing 6, soft green glow `0 0 24px rgba(63,174,106,0.45)` |
| Rule | right-aligned, 24 below, 560 wide | 2px, fades in from transparent (left) to `#74b890` 80% (right) |
| GAME START | right edge at x 1840, top 448, 320 × 72 | 32px, weight 500, letter-spacing 8, `#8fd9ad` on `#4e9b6f` 1px border, dark fill; slow breathe (opacity 0.75 ↔ 1, 3.2 s); hover brightens border and text |

The 80 right margin matches the combat screens.

## Behaviour
GAME START is not wired to anything in the mock. Where it leads (run start, save slots, a cutscene) is the owner's call.

## Check
- Names for the new scene and its nodes go through the naming gate.
- `player-final.svg` and `hand.svg` are the owner's own art and fine to commit. Check them for embedded references before import, as with the other canvas SVGs.
- Title wording (two lines "K CUP" / "DAEMON HUNTER" vs one line) is still open with the owner.
- Font: Alegreya Sans in the mock; the default Godot font stands in until the font decision lands.

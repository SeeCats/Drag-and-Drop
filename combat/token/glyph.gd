extends Resource
class_name Glyph

# A token family's authored visual identity: texture + tint, one .tres per family.
# Art is white-on-transparent (Inkscape) so the color tints it cleanly.

## log/trace tag for the token family
@export var id : String = ""

## white-on-transparent glyph art; tinted by color at draw time
@export var texture : Texture2D

## when non-empty, the glyph renders as this text instead of the texture (mark's "+"); the token's value flows into it ("+2")
@export var symbol : String = ""

## family hue — NOT rendered on the glyph since the white-foreground ruling (2026-08-08); reserved for family-colored surfaces elsewhere (build panel, tooltips)
@export var color : Color = Color.WHITE

## containers may render a pips number inside; strokes/transforms never do
@export var container : bool = true

## pips a fresh token of this family starts with (Vuln, Puncture, Stability: 1)
@export var base_pips : int = 0
## > 0: the token's value is a die of this size, rolled when placed and re-rolled each round start (Mark, Anti mark: 4; Volatility: 6)
@export var die_size : int = 0

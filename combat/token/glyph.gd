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

## hover text for a token of this family; {pips} = its value, {size} = its die size, {extra} = 1 + pips (Lucky's extra rolls)
@export_multiline var description : String = ""


# token is a Token, left untyped: Token preloads a Glyph resource, so a typed reference here would make a load cycle.
## Hover text for one token: the description with its numbers filled in, plus its remaining duration.
func describe_token(token) -> String:
	if description == "":
		return ""
	var template : String = description if token.die_size > 0 else description.replace(" (1d{size})", "")   # a flat-valued token has no die
	var text : String = template.format({"pips": token.pips, "size": token.die_size, "extra": 1 + token.pips, "best": 2 + token.pips})   # best: Lucky's "best of N" (owner 12-22)
	if token.duration >= 1:
		text += " Lasts %d more round%s." % [token.duration, "" if token.duration == 1 else "s"]
	return text

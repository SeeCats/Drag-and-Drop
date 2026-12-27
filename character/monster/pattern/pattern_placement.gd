extends Resource
class_name PatternPlacement

@export var glyph : Glyph
@export var pips : int = 1
## rounds the token stays up; -1 (TokenIcon.INFINITE) = until something overwrites it
@export var duration : int = -1
@export var row : TokenWrite.Row = TokenWrite.Row.DICE
## the fixed cell in the row (0 base, 1 mult, 2 anti); ignored when random
@export_range(0, 2) var index : int = 0
## pick any cell in the row when the token lands
@export var random : bool = false
## the token keeps these pips instead of rolling its glyph's die (Ghost's flat Anti mark 4)
@export var flat_value : bool = false


# The controller passes RunState.keyed_rng(["monster_place"]) at landing; the Party screen's ghosts pass the same key one round
# ahead, drawing the placements in the same order, so a random cell is shown where it will land (owner 12-21).
## Builds the board write for this placement, drawing a random cell from rng.
func to_write(rng: RandomNumberGenerator) -> TokenWrite:
	var write := TokenWrite.new()
	write.glyph = glyph
	write.pips = pips
	write.duration = duration
	write.row = row
	write.index = rng.randi_range(0, 2) if random else index
	write.flat_value = flat_value
	write.source = "monster_pattern"
	write.target_rule = "RANDOM" if random else "FIXED"
	write.random = random
	return write

extends GameEvent
class_name MonsterProjectEvent

# The monster's live dice -> this round's numbers. Runs inside every preview as well as the publish, so it is ALWAYS dry:
# effects may read the board and monster state but only ever change value_list / color_list here.

## live dice + lasting bonuses, column order (base, mult, anti) — mutate these
var value_list : Array[int] = []
var color_list : Array = []
## extra monster hits added after anti (so the player's anti can't cut them), e.g. one per Toxic
var extra_hit_list : Array[int] = []


## Projection dispatches are born dry.
func _init() -> void:
	dry = true


## The resolver's array form; the anti mode is the ANTI die's colour.
func to_pattern() -> Array:
	return [value_list[0], value_list[1], value_list[2], color_list[2]]

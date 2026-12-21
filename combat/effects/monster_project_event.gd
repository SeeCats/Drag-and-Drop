extends GameEvent
class_name MonsterProjectEvent

# The monster's live dice -> this round's numbers. Runs inside every preview as well as the publish, so it is ALWAYS dry:
# effects may read the board and monster state but only ever change value_list / color_list here.

## live dice + lasting bonuses, column order (base, mult, anti) — mutate these
var value_list : Array[int] = []
var color_list : Array = []
## extra monster hits added after anti (so the player's anti can't cut them), e.g. one per Toxic
var extra_hit_list : Array[int] = []
## per chip: how much the player's tokens lower it (Anti mark); the controller applies it after dispatch, floored at 1
var chip_cut : Array[int] = [0, 0, 0]


## Projection dispatches are born dry.
func _init() -> void:
	dry = true


# The anti-type entry is RED because RED's cut target is the player's BASE; it is not the ANTI die's colour (that is Blue).
## The resolver's array form; a monster's anti is always armor (owner 12-18).
func to_pattern() -> Array:
	return [value_list[0], value_list[1], value_list[2], Rollables.Element.RED]

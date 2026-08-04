extends GameEvent
class_name ProjectPatternEvent

# The dice→roll projection seam (get_pattern_from_dice's moment); effects modify the ROLL (e.g. spend charges into MULT).
# ALWAYS dry: this dispatch runs inside every preview trial as well as the commit publish, so effects may read their state here but NEVER mutate it — state changes belong to non-dry seams (COMMIT).

var face_value_list : Array[int]
var element_list : Array   # Rollables.Element per slot
var pattern : Array       # [base, mult, anti, anti_type] — mutate this


## Projection dispatches are born dry.
func _init() -> void:
	dry = true

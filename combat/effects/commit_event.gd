extends GameEvent
class_name CommitEvent

# The turn was committed with an action.
# Effects ACCUMULATE onto the event and the seam applies (clamped, logged) — which also makes the preview free: dispatch the same event shape and read the accumulator without applying.

var action : Dictionary = {}
var face_value_list : Array[int]  # the committed hand (charge relics read the arrangement)
var element_list : Array
var hp_delta : int = 0        # player HP change (heals positive); seam applies + logs actual
var monster_damage : int = 0  # commit-time damage to the monster (blasts); seam applies + logs actual


## Action condition: "" matches any committed action.
func _conditions_pass(effect: Effect) -> bool:
	return effect.condition_action == "" or effect.condition_action == action.get("type", "")

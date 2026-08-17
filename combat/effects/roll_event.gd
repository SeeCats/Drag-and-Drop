extends GameEvent
class_name RollEvent

# The planning-entry roll seam's envelope, reused across its three dispatches (PRE_ROLL mask → base roll → POST_ROLL ops → REROLLED reactions).
# Carries the live hand BY REFERENCE — transform effects mutate the actual controller arrays through it.

var face_value_list : Array[int]
var element_list : Array          # Rollables.Element per slot
var base_mask : Array = []    # PRE_ROLL: which slots the base roll refreshes (bool per slot)
var rerolled : Array = []     # instance record: {slot, element, old, new, source} — source "base" or "op"
var monster_damage : int = 0  # REROLLED accumulator; the seam applies + logs the actual delta


## REROLLED element condition: at least one matching reroll must exist.
func _conditions_pass(e: Effect) -> bool:
	if trigger == Effect.Trigger.REROLLED and e.condition_element >= 0:
		return matching_rerolls(e.condition_element, e.condition_include_base).size() > 0
	return true


# element -1 = any element; base-roll instances count only when include_base.
## The reroll-record entries matching an element.
func matching_rerolls(element: int, include_base: bool = false) -> Array:
	var out : Array = []
	for r in rerolled:
		if not include_base and r.source == "base":
			continue
		if element < 0 or r.element == element:
			out.append(r)
	return out


# The seam uses source "base" for the fresh-hand roll; effects' ops default to "op".
## Rolls one slot now and records the instance.
func reroll_slot(slot: int, source: String = "op") -> void:
	var old : int = face_value_list[slot]
	face_value_list[slot] = randi_range(1, 6)
	rerolled.append({"slot": slot, "element": element_list[slot], "old": old, "new": face_value_list[slot], "source": source})


# For effects that compute the new face themselves (lucky keeps-highest) instead of rolling blind.
## Sets one slot to a computed face and records the instance.
func set_slot(slot: int, value: int, source: String = "op") -> void:
	var old : int = face_value_list[slot]
	face_value_list[slot] = value
	rerolled.append({"slot": slot, "element": element_list[slot], "old": old, "new": value, "source": source})

extends Effect

# "The current highest die skips its reroll" — PRE_ROLL mask transform.
# Highest is judged on live pre-roll face_value_list (last round's end hand); first slot wins ties.

## Masks the highest die out of the base roll.
func effect(event: GameEvent) -> bool:
	var e : RollEvent = event
	var best : int = 0
	for i in range(1, e.face_value_list.size()):
		if e.face_value_list[i] > e.face_value_list[best]:
			best = i
	e.base_mask[best] = false
	return true

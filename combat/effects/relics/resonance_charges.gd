extends ChargePool

# "Resonance" policy: +1 charge per die on its HOME slot; all dice off-home spends the pool into the projected roll's MULT.

const HOME := [0, 1, 2]   # authored column element_list: RED, GREEN, BLUE


## +1 charge per die on its home slot.
func _gain(c: CommitEvent) -> int:
	return _home_count(c.element_list)


## Spends when all dice are off-home.
func _spend_condition(_face_value_list: Array, element_list: Array) -> bool:
	return _home_count(element_list) == 0


## Adds the pool to the projected MULT.
func _boost(p: ProjectPatternEvent) -> void:
	p.pattern[Rollables.RollIndex.MULT] += charges


## How many dice sit on their home slot.
func _home_count(element_list: Array) -> int:
	var n : int = 0
	for i in element_list.size():
		if element_list[i] == HOME[i]:
			n += 1
	return n

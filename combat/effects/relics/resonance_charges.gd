extends ChargePool

# "Resonance" policy: +1 charge per die on its HOME slot; all dice off-home spends the pool into the projected roll's MULT.

const HOME := [0, 1, 2]   # authored column elements: RED, GREEN, BLUE


## +1 charge per die on its home slot.
func _gain(c: CommitEvent) -> int:
	return _home_count(c.elements)


## Spends when all dice are off-home.
func _spend_condition(_values: Array, elements: Array) -> bool:
	return _home_count(elements) == 0


## Adds the pool to the projected MULT.
func _boost(p: ProjectRollEvent) -> void:
	p.roll[Rollables.RollIndex.MULT] += charges


## How many dice sit on their home slot.
func _home_count(elements: Array) -> int:
	var n : int = 0
	for i in elements.size():
		if elements[i] == HOME[i]:
			n += 1
	return n

extends Effect

# "The slot holding [condition_element] always rerolls" — POST_ROLL op.
# The element comes from the declared condition field (data-configured: one script, any element via .tres).

## Rerolls every slot holding the condition element.
func effect(event: GameEvent) -> bool:
	var e : RollEvent = event
	var did : bool = false
	for i in e.element_list.size():
		if e.element_list[i] == condition_element:
			e.reroll_slot(i)
			did = true
	return did

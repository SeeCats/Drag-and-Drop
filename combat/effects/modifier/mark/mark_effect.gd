extends Effect
class_name MarkEffect

# The player's Mark (+1dN): adds its current roll to the column it sits in. A die Mark travels with its die; a slot Mark stays; both apply.

@export var mark_glyph : Glyph


## Adds every Mark's value to its column of the projected pattern.
func effect(event: GameEvent) -> bool:
	var project := event as ProjectPatternEvent
	if project == null:
		return false
	var acted := false
	for i in mini(event.dice_list.size(), 3):
		for token in [event.dice_list[i].current_token, event.player_slot_token_list[i]]:
			if token.glyph == mark_glyph:
				project.pattern[i] += token.pips
				acted = true
	return acted

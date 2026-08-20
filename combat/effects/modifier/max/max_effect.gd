extends Effect
class_name MaxEffect

# The max family's interpreter: a maxed position reads its die's top face at projection.
# Slot tokens max whatever die is routed into the column; die tokens max the die wherever it sits.
# maxi keeps mark stacks above the top face alive (the marked-die-into-maxed-slot jackpot).
# Display debt: the die face still shows the rolled value — pattern/preview carry the max.

## the max family's glyph
@export var max_glyph : Glyph


## Lifts each maxed position's pattern channel to its die's top face.
func effect(event: GameEvent) -> bool:
	var project := event as ProjectPatternEvent
	if project == null:
		return false
	var acted := false
	for i in event.dice_list.size():
		var maxed : bool = event.dice_list[i].current_token.glyph == max_glyph
		maxed = maxed or event.player_slot_token_list[i].glyph == max_glyph
		if not maxed:
			continue
		project.pattern[i] = maxi(project.pattern[i], event.dice_list[i].face_list.max())
		acted = true
	return acted

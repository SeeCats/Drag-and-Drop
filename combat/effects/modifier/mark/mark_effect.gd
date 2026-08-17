extends Effect
class_name MarkEffect

@export var tree : Glyph 

func effect(event: GameEvent):
	var project = event as ProjectPatternEvent
	var acted:= false
	for i in event.player_dice_token_list.size():
		var token : Token = event.player_dice_token_list[i]
		if token.glyph == tree:
			project.pattern[i] += token.pips
			acted = true
	for i in event.player_slot_token_list.size():
		var token : Token = event.player_slot_token_list[i]
		if token.glyph == tree:
			project.pattern[i] += token.pips
			acted = true		
	
	return acted
	

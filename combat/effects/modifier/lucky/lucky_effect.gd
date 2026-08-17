extends Effect
class_name LuckyEffect

# Applies ADDED lucky from board tokens; innate lucky lives inside RollTypeLucky.
# Both use RollType.lucky_roll(), so a lucky chance means the same thing from every source.
# No-ops until events carry dice_list (the controller does not stamp dice yet).

## the lucky family's glyph; tokens wearing it grant chances
@export var lucky_glyph : Glyph


## Gives each lucky-marked dice its extra chances, keeping the highest face.
func effect(event: GameEvent) -> bool:
	var roll_event := event as RollEvent
	if roll_event == null or event.dice_list.is_empty():
		return false
	var acted := false
	for i in event.player_dice_token_list.size():
		var token : Token = event.player_dice_token_list[i]
		if token.glyph != lucky_glyph:
			continue
		var dice : DiceResource = event.dice_list[i]
		var old : int = roll_event.face_value_list[i]
		var best : int = old
		# Which token number carries lucky xN (pips vs duration) is an open Design ruling; pips assumed for now.
		for _chance in maxi(token.pips, 1):
			best = RollType.lucky_roll(dice.face_list, best)
		if best != old:
			roll_event.set_slot(i, best)
			acted = true
	return acted

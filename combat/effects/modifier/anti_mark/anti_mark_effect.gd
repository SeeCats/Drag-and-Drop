extends Effect
class_name AntiMarkEffect

# Anti mark (enemy chip) holds a die roll (re-rolled each round start); the chip it sits on reads that much lower.
# Runs on the player's host during the monster projection; the controller applies chip_cut floored at the chip's minimum (1).

@export var anti_mark_glyph : Glyph


## Adds each Anti mark's value to its chip's cut.
func effect(event: GameEvent) -> bool:
	var project := event as MonsterProjectEvent
	if project == null:
		return false
	var acted := false
	for i in event.monster_token_list.size():
		var token : Token = event.monster_token_list[i]
		if token.glyph == anti_mark_glyph:
			project.chip_cut[i] += token.pips * token.bonus_mult
			acted = true
	return acted

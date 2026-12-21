extends Effect
class_name AntiMarkEffect

# Anti mark lowers the number it sits on. On a monster chip it holds a die roll (re-rolled each round start) and the controller applies chip_cut floored at 1.
# On the player's side (a monster places it there, e.g. Elite Ghost on your MULT slot) it lowers that column, floored at the column die's minimum.

@export var anti_mark_glyph : Glyph


## MONSTER_PROJECT: adds each monster-chip Anti mark to its chip's cut. PROJECT_PATTERN: lowers each player column under an Anti mark.
func effect(event: GameEvent) -> bool:
	if event is MonsterProjectEvent:
		return _cut_monster(event as MonsterProjectEvent)
	if event is ProjectPatternEvent:
		return _cut_player(event as ProjectPatternEvent)
	return false


## Adds each Anti mark on the monster's chips to that chip's cut.
func _cut_monster(project: MonsterProjectEvent) -> bool:
	var acted := false
	for i in project.monster_token_list.size():
		var token : Token = project.monster_token_list[i]
		if token.glyph == anti_mark_glyph:
			project.chip_cut[i] += token.pips * token.bonus_mult
			acted = true
	return acted


## Lowers each player column carrying an Anti mark (on its die or its slot), never below that die's minimum.
func _cut_player(project: ProjectPatternEvent) -> bool:
	var acted := false
	for i in mini(project.dice_list.size(), 3):
		var die : DiceResource = project.dice_list[i]
		for token in [die.current_token, project.player_slot_token_list[i]]:
			if token.glyph != anti_mark_glyph:
				continue
			var floor_value : int = die.face_list.min() if not die.face_list.is_empty() else 1
			project.pattern[i] = maxi(project.pattern[i] - token.pips * token.bonus_mult, mini(floor_value, project.pattern[i]))
			acted = true
	return acted

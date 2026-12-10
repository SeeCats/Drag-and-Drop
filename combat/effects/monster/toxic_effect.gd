extends Effect
class_name ToxicEffect

@export var glyph : Glyph = preload("res://combat/effects/modifier/toxic/toxic.tres")


## MONSTER_PROJECT: one extra monster hit per Toxic on the player's dice, equal to its pips (after anti, so anti can't cut it).
func effect(event: GameEvent) -> bool:
	var project := event as MonsterProjectEvent
	var acted := false
	for die in event.dice_list:
		if die.current_token.glyph == glyph:
			project.extra_hit_list.append(die.current_token.pips)
			acted = true
	return acted

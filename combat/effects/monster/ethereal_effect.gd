extends Effect
class_name EtherealEffect

@export var glyph : Glyph = preload("res://combat/effects/modifier/ethereal/ethereal.tres")
## the numbers + colours the monster fights with while the token is up
@export var override : Pattern


## MONSTER_PROJECT: while an Ethereal sits anywhere on the monster's chips, its dice become the override.
func effect(event: GameEvent) -> bool:
	if not override:
		return false
	for token in event.monster_token_list:
		if token.glyph == glyph:
			var project := event as MonsterProjectEvent
			project.value_list.assign([override.base, override.mult, override.anti])
			project.color_list = override.color_list()
			return true
	return false

extends Effect
class_name GrowthEffect

# Poly Switch (owner 12-18): its token lands on a random spot of its own; the player can overwrite it at commit to deny the buff.
@export var glyph : Glyph = preload("res://combat/effects/modifier/replica/replica.tres")
@export var amount : int = 1


## MONSTER_COMMIT: every growth token still on the monster is consumed and its spot's stat gains +amount for the rest of the fight.
func effect(event: GameEvent) -> bool:
	var seam := event as MonsterSeamEvent
	var acted := false
	for i in event.monster_token_list.size():
		var token : Token = event.monster_token_list[i]
		if token.glyph != glyph:
			continue
		var color : int = seam.color_list[i]   # fixed by slot, so the colour bonus lands on this spot
		seam.color_bonus_delta[color] = seam.color_bonus_delta.get(color, 0) + amount
		if not event.dry:
			token.expire()   # consumed
		acted = true
	return acted

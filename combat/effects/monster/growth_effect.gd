extends Effect
class_name GrowthEffect

@export var glyph : Glyph = preload("res://combat/effects/modifier/replica/replica.tres")
## the monster chip the token must still be on at commit (0 base, 1 mult, 2 anti)
@export_range(0, 2) var cell : int = 1
## the colour that grows; it only grows on rounds this colour's die sits in the cell
@export var grow_color : Rollables.Element = Rollables.Element.GREEN
@export var amount : int = 1


# Owner guesses pending the Poly Switch rule: grows at commit (so a commit-time overwrite stops it), counts from next round, colour is authored here not on the token.
## MONSTER_COMMIT: if the token survived on its cell and the matching colour sits there, stage a lasting +amount to that colour.
func effect(event: GameEvent) -> bool:
	var seam := event as MonsterSeamEvent
	if event.monster_token_list[cell].glyph != glyph or seam.color_list[cell] != grow_color:
		return false
	seam.color_bonus_delta[grow_color] = seam.color_bonus_delta.get(grow_color, 0) + amount
	return true

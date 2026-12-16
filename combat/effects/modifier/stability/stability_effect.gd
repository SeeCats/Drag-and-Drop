extends Effect
class_name StabilityEffect

# A Stability on a die: when that die rolls lower than its current face, it keeps the current face and spends one pip; it dies at 0.
# Covers the round-start roll (the swap gamble's commit reroll is not covered yet).

@export var stability_glyph : Glyph


## Holds each Stability die whose fresh roll came up lower, spending a pip.
func effect(event: GameEvent) -> bool:
	var roll_event := event as RollEvent
	if roll_event == null or event.dry:
		return false
	var acted := false
	for entry in roll_event.rerolled:
		var die : DiceResource = roll_event.dice_list[entry.slot]
		var token : Token = die.current_token
		if token.glyph != stability_glyph or entry.new >= entry.old:
			continue
		die.current_value = entry.old
		entry.new = entry.old
		token.pips -= 1
		if token.pips <= 0:
			token.expire()   # spent: the consumed death
		acted = true
	return acted

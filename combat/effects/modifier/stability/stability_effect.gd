extends Effect
class_name StabilityEffect

# A Stability on a die, or on the slot of the column the die stands in (owner 12-21, token hosting rule): when that die rolls lower
# than its current face, it keeps the face and the Stability spends one pip; it dies at 0. One hold per roll; the slot's pip is spent first.
# Covers the round-start roll here and the swap gamble's commit reroll through try_hold (owner 12-21).

@export var stability_glyph : Glyph


## Holds each Stability die whose fresh roll came up lower, spending a pip.
func effect(event: GameEvent) -> bool:
	var roll_event := event as RollEvent
	if roll_event == null or event.dry:
		return false
	var acted := false
	for entry in roll_event.rerolled:
		var die : DiceResource = roll_event.dice_list[entry.slot]
		if not try_hold(stability_glyph, die.current_token, roll_event.player_slot_token_list[entry.slot], entry.old, entry.new):
			continue
		die.current_value = entry.old
		entry.new = entry.old
		acted = true
	return acted


# The slot's Stability is spent first: the die's own travels with it and is worth keeping.
## Spends a pip from the Stability protecting a lower roll; true when the die should keep its old face.
static func try_hold(glyph: Glyph, die_token: Token, slot_token: Token, old: int, new: int) -> bool:
	if new >= old:
		return false
	var token : Token = null
	if slot_token and slot_token.glyph == glyph:
		token = slot_token
	elif die_token and die_token.glyph == glyph:
		token = die_token
	if token == null:
		return false
	token.pips -= 1
	if token.pips <= 0:
		token.expire()   # spent: the consumed death
	return true

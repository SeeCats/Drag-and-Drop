extends Effect
class_name LuckyEffect

# A Lucky (on a die, or on the slot the die sits in) makes every roll of that die roll extra times and keep the highest.
# Never consumed: it stays until overwritten (owner 12-09). Each Lucky = 1 extra roll + its pips (Lucky pips suffix).
# POST_ROLL folds the extra rolls into the round-start roll's record. The swap gamble's reroll is lifted by the controller through
# gamble_lift (owner 12-23: after the commit's tokens land, so a Lucky placed this commit already helps).

## the lucky family's glyph
@export var lucky_glyph : Glyph


## POST_ROLL: re-rolls the lucky positions' fresh faces; COMMIT: proposes the same for the swap gamble's rerolled die.
func effect(event: GameEvent) -> bool:
	if event.dry:
		return false
	if event is RollEvent:
		return _lift_roll(event as RollEvent)
	return false


# The extra draws replace the base entry's result (same roll, not a new reroll), so reroll counters never see Lucky.
## Applies the extra rolls to each lucky position the base roll refreshed.
func _lift_roll(roll_event: RollEvent) -> bool:
	var acted := false
	for entry in roll_event.rerolled:
		if entry.source != "base":
			continue
		var extra : int = _extra_rolls(roll_event, entry.slot)
		if extra == 0:
			continue
		var die : DiceResource = roll_event.dice_list[entry.slot]
		die.current_value = _best_of(die, die.current_value, extra)
		entry.new = die.current_value
		acted = true
	return acted

 	
# Each Lucky on the die or on its slot gives 1 + its pips extra draws, the same count _extra_rolls gives the round-start roll.
## The swap gamble's lifted face: the best of the rerolled face and the Lucky draws on this die's column.
static func gamble_lift(glyph: Glyph, die: DiceResource, slot_token: Token) -> int:
	var extra : int = 0
	for token in [die.current_token, slot_token]:
		if token and token.glyph == glyph:
			extra += 1 + token.pips
	var best : int = die.current_value
	for _i in extra:
		best = maxi(best, RollType.lucky_sample(die.face_list, best))
	return best


## Extra rolls at one column: each Lucky there gives 1 + its pips; 0 when neither die nor slot is lucky.
func _extra_rolls(event: GameEvent, slot: int) -> int:
	if slot < 0 or slot >= event.dice_list.size():
		return 0
	var extra : int = 0
	for token in [event.dice_list[slot].current_token, event.player_slot_token_list[slot]]:
		if token.glyph == lucky_glyph:
			extra += 1 + token.pips   # base Lucky = one extra roll; Lucky pips add 1 / 2 / 3 more
	return extra


## The best of the current face and `extra` more draws from the die's own faces.
func _best_of(die: DiceResource, current: int, extra: int) -> int:
	var best : int = current
	for _i in extra:
		best = maxi(best, RollType.lucky_sample(die.face_list, best))
	return best

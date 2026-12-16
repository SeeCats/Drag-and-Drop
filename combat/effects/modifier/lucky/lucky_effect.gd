extends Effect
class_name LuckyEffect

# A Lucky (on a die, or on the slot the die sits in) makes every roll of that die roll extra times and keep the highest.
# Never consumed: it stays until overwritten (owner 12-09). Each Lucky = 1 extra roll + its pips (Lucky pips suffix).
# POST_ROLL folds the extra rolls into the round-start roll's record; COMMIT does the same for the swap gamble's reroll.

## the lucky family's glyph
@export var lucky_glyph : Glyph


## POST_ROLL: re-rolls the lucky positions' fresh faces; COMMIT: proposes the same for the swap gamble's rerolled die.
func effect(event: GameEvent) -> bool:
	if event.dry:
		return false
	if event is RollEvent:
		return _lift_roll(event as RollEvent)
	if event is CommitEvent:
		return _lift_gamble(event as CommitEvent)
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


## Proposes a keep-highest upgrade for the die the swap gamble rerolled at commit.
func _lift_gamble(commit_event: CommitEvent) -> bool:
	if commit_event.action.get("type") != "swap":
		return false
	var slot : int = commit_event.action.get("to", -1)
	var extra : int = _extra_rolls(commit_event, slot)
	if slot < 0 or extra == 0:
		return false
	var die : DiceResource = commit_event.dice_list[slot]
	commit_event.face_upgrade_list.append({"slot": slot, "value": _best_of(die, die.current_value, extra)})
	return true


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

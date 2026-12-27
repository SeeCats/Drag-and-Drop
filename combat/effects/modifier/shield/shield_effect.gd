extends Effect
class_name ShieldEffect

# A Shield on a die or slot adds a wall of its host die's current value + its pips to the round's one shield amount.
# A slot Shield's host is the die sitting in its column. The shield absorbs the monster's hits after anti and lasts the round.
# Owner 12-22: a player Shield is consumable; it lands with duration 1 (`CombatRework._land_on`) and is removed at round end.

@export var shield_glyph : Glyph


## Adds every Shield's wall to the ledger.
func effect(event: GameEvent) -> bool:
	var ledger := event as LedgerEvent
	if ledger == null:
		return false
	var acted := false
	for i in event.dice_list.size():
		for token in [event.dice_list[i].current_token, event.player_slot_token_list[i]]:
			if token.glyph == shield_glyph:
				ledger.wall += (event.dice_list[i].current_value + token.pips) * token.bonus_mult
				acted = true
	return acted

extends Effect
class_name VolatilityEffect

# Volatility (enemy chip) holds a die roll (re-rolled each round start). While the player is penetrating (Blue in ANTI),
# every Volatility pops at commit for its roll × Blue's current value, then is used up (previews keep it).

@export var volatility_glyph : Glyph


## Pops every Volatility when the committed arrangement is penetrating.
func effect(event: GameEvent) -> bool:
	var commit_event := event as CommitEvent
	if commit_event == null or not commit_event.followup or event.anti_element() != Rollables.Element.BLUE:
		return false   # owner 12-23: pays on the payout pass, on the board after the commit's tokens land
	var acted := false
	for i in event.monster_token_list.size():
		var token : Token = event.monster_token_list[i]
		if token.glyph != volatility_glyph:
			continue
		commit_event.add_payout(volatility_glyph.id, token.pips * event.blue_value() * token.bonus_mult)
		if not event.dry:
			token.expire()
		acted = true
	return acted

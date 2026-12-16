extends Effect
class_name VolatilityEffect

# Volatility (enemy chip) holds a die roll (re-rolled each round start). While the player is penetrating (Blue in ANTI),
# every Volatility pops at commit for its roll × Blue's current value, then is used up (previews keep it).

@export var volatility_glyph : Glyph


## Pops every Volatility when the committed arrangement is penetrating.
func effect(event: GameEvent) -> bool:
	var commit_event := event as CommitEvent
	if commit_event == null or event.anti_element() != Rollables.Element.BLUE:
		return false
	var acted := false
	for token in event.monster_token_list:
		if token.glyph != volatility_glyph:
			continue
		commit_event.monster_damage += token.pips * event.blue_value() * token.bonus_mult
		if not event.dry:
			token.expire()
		acted = true
	return acted

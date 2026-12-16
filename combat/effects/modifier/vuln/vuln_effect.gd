extends Effect
class_name VulnEffect

# Vuln (enemy chip): its pips are charges per round; each of the player's first landed hits spends one and is doubled. Refills every round.

@export var vuln_glyph : Glyph


## Adds every Vuln's pips to the round's doubled-hit charges.
func effect(event: GameEvent) -> bool:
	var ledger := event as LedgerEvent
	if ledger == null:
		return false
	var acted := false
	for token in event.monster_token_list:
		if token.glyph == vuln_glyph:
			ledger.vuln_charges += token.pips
			acted = true
	return acted

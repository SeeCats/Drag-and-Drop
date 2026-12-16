extends Effect
class_name PunctureEffect

# Puncture (enemy chip): every landed player hit deals +pips; only the highest Puncture applies (Punctures stack lifts that).

@export var puncture_glyph : Glyph


## Records every Puncture's bonus and applies the highest.
func effect(event: GameEvent) -> bool:
	var ledger := event as LedgerEvent
	if ledger == null:
		return false
	for token in event.monster_token_list:
		if token.glyph == puncture_glyph:
			ledger.puncture_list.append(token.pips * token.bonus_mult)
	if ledger.puncture_list.is_empty():
		return false
	ledger.puncture = ledger.puncture_list.max()
	return true

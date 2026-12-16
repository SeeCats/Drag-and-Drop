extends Effect
class_name ResonanceEffect

# A die carrying the die-form Resonance, sitting on a slot carrying the slot-form Resonance, detonates at commit:
# one damage instance of Green's maximum + both tokens' pips, ignoring anti; both tokens are used up (previews keep them).

@export var dice_glyph : Glyph
@export var slot_glyph : Glyph


## Detonates every aligned pair.
func effect(event: GameEvent) -> bool:
	var commit_event := event as CommitEvent
	if commit_event == null:
		return false
	for i in event.dice_list.size():
		var die_token : Token = event.dice_list[i].current_token
		var slot_token : Token = event.player_slot_token_list[i]
		if die_token.glyph != dice_glyph or slot_token.glyph != slot_glyph:
			continue
		var damage : int = event.green_max() + die_token.pips + slot_token.pips
		commit_event.detonation_list.append(damage)
		commit_event.monster_damage += damage
		if not event.dry:
			die_token.expire()
			slot_token.expire()
	return not commit_event.detonation_list.is_empty()

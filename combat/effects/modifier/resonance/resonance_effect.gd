extends Effect
class_name ResonanceEffect

# At round start, each dice carrying the dice-form Resonance puts a slot-form copy on a random slot; the copy lasts that round.
# A dice carrying Resonance that sits on a slot Resonance at commit detonates: Green's maximum + the dice token's pips, ignoring anti.
# Only the dice token is used up; previews keep it.
# Clone suffix (owner 12-31): a detonation puts a Clone on a slot (SuffixEffect._stage_resonance, placement pass); a Resonance die on a Clone fires twice, then the Clone is used up.

@export var dice_glyph : Glyph
@export var slot_glyph : Glyph
@export var clone_glyph : Glyph


## Places the slot copies at round start and detonates every aligned pair at commit.
func effect(event: GameEvent) -> bool:
	if event is RollEvent:
		var rng : RandomNumberGenerator = RunState.keyed_rng([id])
		for dice in event.dice_list:
			if dice.current_token.glyph != dice_glyph:
				continue
			var write := TokenWrite.new()
			write.row = TokenWrite.Row.SLOT
			write.index = rng.randi_range(0, 2)
			write.glyph = slot_glyph
			write.target_rule = "RANDOM_SLOT"
			write.random = true
			event.token_write_list.append(write)
		return not event.token_write_list.is_empty()
	var commit_event := event as CommitEvent
	if commit_event == null or not commit_event.followup:
		return false   # owner 12-23: pays on the payout pass, on the board after the commit's tokens land
	for i in event.dice_list.size():
		var die_token : Token = event.dice_list[i].current_token
		var slot_token : Token = event.player_slot_token_list[i]
		if die_token.glyph != dice_glyph or slot_token.glyph not in [slot_glyph, clone_glyph]:
			continue
		var damage : int = (event.green_max() + die_token.pips) * (2 if slot_token.glyph == clone_glyph else 1)
		commit_event.detonation_list.append(damage)
		commit_event.add_payout(dice_glyph.id, damage)
		if not event.dry:
			die_token.expire()
			if slot_token.glyph == clone_glyph:
				slot_token.expire()
	return not commit_event.detonation_list.is_empty()

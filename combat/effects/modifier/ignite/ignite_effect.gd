extends Effect
class_name IgniteEffect

# Ignite (owner 12-31 19:07, replaces the old ticking Ignite): a monster slot token, one round.
# The nth Ignite the player generates this fight deals (Red's minimum + its pips) × n, once, on the commit that places it, ignoring armour.
# The count includes the Ignite being placed, is per fight (a new life of the same monster is the same fight), and Head start raises where it starts.
# Placement pass (STAGED_WRITES step): each staged Ignite write takes its n into bonus_mult, so the preview and the ghost know it.
# Payout pass: every Ignite on the monster's slots was placed this commit (slot tokens last one round), and pays (Red min + pips) × n.
# The count lives on this instance; the .tres is shared between fights, so it resets on each fight's first roll. Dry dispatches never move it.

## the ignite family's glyph
@export var ignite_glyph : Glyph

## Ignites generated this fight (owner 12-31)
var _fight_count : int = 0


## Resets the count, numbers the commit's Ignites, and pays them.
func effect(event: GameEvent) -> bool:
	if event is RollEvent:
		if (event as RollEvent).first_round and not event.dry:
			_fight_count = 0
		return false
	var commit_event := event as CommitEvent
	if commit_event == null:
		return false
	if event.trigger == Effect.Trigger.STAGED_WRITES:
		return _number_writes(commit_event) if not commit_event.followup else false
	if not commit_event.followup:
		return false
	var paid := false
	for token in event.monster_slot_token_list:
		if token.glyph == ignite_glyph:
			var damage : int = (event.red_min() + token.pips) * token.bonus_mult
			commit_event.ignite_tick_list.append(damage)
			commit_event.add_payout(ignite_glyph.id, damage)
			paid = true
	return paid


# Head start (suffix ignite_head_start) adds its value to where the count starts.
## Gives each staged Ignite its place n in the fight's count.
func _number_writes(ev: CommitEvent) -> bool:
	var head_start : SuffixEffect = SuffixEffect._held_suffix(SuffixEffect.Kind.IGNITE_HEAD_START)
	var n : int = _fight_count + (head_start._value() if head_start else 0)
	var numbered := false
	for write in ev.token_write_list:
		if write.glyph == ignite_glyph and write.row == TokenWrite.Row.MONSTER_SLOT:
			n += 1
			write.bonus_mult = n
			numbered = true
			if not ev.dry:
				_fight_count += 1
	return numbered

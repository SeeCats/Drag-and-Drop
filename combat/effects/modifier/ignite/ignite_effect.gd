extends Effect
class_name IgniteEffect

# Each Ignite on the monster's chips ticks once per commit for Red's minimum + its pips, ignoring anti and MULT (no expiry).
# Owner 12-23: every Ignite on the board AFTER the commit's tokens land ticks exactly once (the payout pass).
# Ticks are recorded on the event so suffixes (tempo, Fire flood, Marked ignite, Resonant flare) can scale them.

## the ignite family's glyph
@export var ignite_glyph : Glyph


## Adds one tick per Ignite on the monster to the commit's damage.
func effect(event: GameEvent) -> bool:
	var commit_event := event as CommitEvent
	if commit_event == null or not commit_event.followup:
		return false
	for token in event.monster_token_list:
		if token.glyph == ignite_glyph:
			var tick : int = (event.red_min() + token.pips) * token.bonus_mult
			commit_event.ignite_tick_list.append(tick)
			commit_event.add_payout(ignite_glyph.id, tick)
	return not commit_event.ignite_tick_list.is_empty()

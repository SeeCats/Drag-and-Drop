extends Effect
class_name IgniteEffect

# The ignite family's interpreter: at commit, every ignite token on the monster's row burns for its pips.
# Damage rides CommitEvent.monster_damage — _fire_commit_event() applies and logs it, and the DEAL subtext previews it.

## the ignite family's glyph; monster-row tokens wearing it burn
@export var ignite_glyph : Glyph


## Accumulates burn damage from the monster's ignite tokens onto the commit.
func effect(event: GameEvent) -> bool:
	var commit_event := event as CommitEvent
	if commit_event == null:
		return false
	var burn : int = 0
	for token in event.monster_token_list:
		if token.glyph == ignite_glyph:
			burn += maxi(token.pips, 1)
	if burn == 0:
		return false
	commit_event.monster_damage += burn
	return true

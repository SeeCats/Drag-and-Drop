extends Effect
class_name LuckyEffect

# At commit, each dice wearing a lucky token takes its chances at a bigger face (upward only).
# Proposes {slot, value} onto the event; combat_rework's commit seam applies the upgrade and consumes the token.
# Dry previews propose nothing: the DEAL preview shows the guaranteed floor, the upgrade is pure upside.

## the lucky family's glyph; tokens wearing it grant chances
@export var lucky_glyph : Glyph


## Rolls each lucky-marked dice's chances and proposes the winners.
func effect(event: GameEvent) -> bool:
	var commit_event := event as CommitEvent
	if commit_event == null or event.dry:
		return false
	var acted := false
	for i in event.dice_list.size():
		var dice : DiceResource = event.dice_list[i]
		if dice.current_token.glyph != lucky_glyph:
			continue
		var best : int = dice.current_value
		var rolled_list : Array[int] = []
		# Which token number carries lucky xN (pips vs duration) is an open Design ruling; pips assumed for now.
		for _chance in maxi(dice.current_token.pips, 1):
			var candidate : int = RollType.lucky_sample(dice.face_list, best)
			rolled_list.append(candidate)   # the raw draw, logged even when it loses
			best = maxi(best, candidate)
		# A failed chance is still SPENT: the proposal carries the (possibly unchanged) value so the seam consumes the token either way.
		commit_event.face_upgrade_list.append({"slot": i, "value": best, "rolled": rolled_list})
		acted = true
	return acted

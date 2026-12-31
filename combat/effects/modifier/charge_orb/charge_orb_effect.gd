extends Effect
class_name ChargeOrbEffect

# Charge orb (player die token, permanent; inbox 2026.12.30_20.20): every commit, each die carrying one deals its current number + the orb's pips, ignoring armour.
# Pays on the payout pass, so it reads the die after the swap's reroll (owner 12-23). Pips: +1 damage each (owner 12-31).
# A Mark on the orb's slot adds its value (owner 12-30, the Anchor suffix places one).

@export var orb_glyph : Glyph


# The die's current_value is its final face on the payout pass; the preview sets each trial face before this runs.
## Adds every orb's damage to the commit's payout.
func effect(event: GameEvent) -> bool:
	var commit_event := event as CommitEvent
	if commit_event == null or not commit_event.followup:
		return false
	var fired := false
	for i in event.dice_list.size():
		var dice : DiceResource = event.dice_list[i]
		if dice.current_token.glyph != orb_glyph:
			continue
		var slot_token : Token = event.player_slot_token_list[i]
		var mark : int = slot_token.pips if slot_token.glyph == BoonCatalog.G["mark"] else 0
		var times : int = 2 if slot_token.glyph == BoonCatalog.G["resonance_clone"] else 1   # owner 12-31: a die token on a Clone fires twice
		commit_event.add_payout(orb_glyph.id, (dice.current_value + dice.current_token.pips + mark) * times)
		fired = true
	return fired

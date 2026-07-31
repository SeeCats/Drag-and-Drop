extends Character
class_name PlayerCharacter

# Lean player entity for the rework: just HP + round_participants membership + Combatants registration.
# The fat player_vbox scene and its rotate/swap/dice-roll/preview bridge were retired 2026-06-30, so this script no longer carries any of that.


## Registers as the live player.
func _ready() -> void:
	super()
	Combatants.player = self


## Clears the registry ref on free (guarded).
func _exit_tree() -> void:
	super()
	if Combatants.player == self:
		Combatants.player = null

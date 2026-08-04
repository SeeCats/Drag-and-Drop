extends ActionClock

# Clock payload (debuff): the firing commit detonates for `damage` INTO the player (the seam applies clamped + logs).
# Deterministic, so a staged detonation previews as "· -N hp" on the DEAL subtext.

@export var damage : int = 10


## Detonates into the player.
func _fire(c: CommitEvent) -> void:
	c.hp_delta -= damage

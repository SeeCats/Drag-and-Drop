extends ActionClock

# Clock payload: the firing commit deals `damage` to the monster (the seam applies + logs).

@export var damage : int = 10


## Deals the damage to the monster.
func _fire(c: CommitEvent) -> void:
	c.monster_damage += damage

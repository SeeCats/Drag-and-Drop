extends Rollables
class_name Character

# Base combatant: an Hp ref + round_participants membership so the FSM can round_start() it and read its HP through Combatants.

@export var hp : Hp
@export var round_start_priority : int = 100


## Joins the round_participants group.
func _ready() -> void:
	add_to_group("round_participants")


## Cleanup hook; subclasses super() this before their own cleanup.
func _exit_tree() -> void:
	pass


## Round-start hook; subclasses override (e.g. the monster advances its pattern).
func round_start():
	pass

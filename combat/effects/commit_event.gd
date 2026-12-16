extends GameEvent
class_name CommitEvent

# The turn was committed with an action.
# Effects ACCUMULATE onto the event and the seam applies (clamped, logged) — which also makes the preview free: dispatch the same event shape and read the accumulator without applying.

var action : Dictionary = {}
var face_upgrade_list : Array = []   # {slot, value} proposals (lucky); the seam applies them before the pattern publishes
var hp_delta : int = 0        # player HP change (heals positive); seam applies + logs actual
var monster_damage : int = 0  # commit-time damage to the monster (blasts); seam applies + logs actual
## per-round token payouts the interpreters record so suffixes can scale them
var ignite_tick_list : Array[int] = []   # one entry per Ignite tick dealt this commit
var detonation_list : Array[int] = []    # one entry per Resonance detonation
## the monster's HP when the commit fires (Volatility finisher's lethal check)
var monster_hp : int = 0


## Action condition: "" matches any committed action.
func _conditions_pass(effect: Effect) -> bool:
	return effect.condition_action == "" or effect.condition_action == action.get("type", "")

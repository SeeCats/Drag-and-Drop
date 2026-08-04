extends Effect
class_name ChargePool

# Charge GATE base: a capped pool that gains at commit, and is spent whole by the commit where the spend condition holds.
# The spend is visible one step earlier, at roll projection: the boost applies to the projected roll, so previews and the publish see identical numbers.
# Subclasses implement only the three policy hooks: _gain() (charges this commit earns), _spend_condition() (when the pool is consumed), _boost() (what spending does to the projected roll).
# Accounting and the dry law live here once: previews compute gains/spends but never write charges.
# Expects trigger_list = COMMIT + PROJECT_PATTERN in the .tres.

@export var cap : int = 3
@export var charges : int = 0   # live pool; author a starting charge in the .tres


## Runs the pool: boost at projection, gain/spend at commit.
func effect(event: GameEvent) -> bool:
	if event.trigger == Effect.Trigger.PROJECT_PATTERN:
		var p : ProjectPatternEvent = event
		if charges > 0 and _spend_condition(p.face_value_list, p.element_list):
			_boost(p)
			return true
		return false
	if event.trigger == Effect.Trigger.COMMIT:
		var c : CommitEvent = event
		if _spend_condition(c.face_value_list, c.element_list):
			var had : int = charges
			if not c.dry:
				charges = 0   # the boost was already projected; the commit consumes the pool
			return had > 0
		var gained : int = clampi(_gain(c), 0, cap - charges)
		if not c.dry:
			charges += gained
		return gained > 0
	return false


# The base clamps the result to cap.
## Policy hook: charges this (non-spending) commit earns.
func _gain(_c: CommitEvent) -> int:
	return 0


# Judged identically at projection and commit.
## Policy hook: does this hand consume the pool?
func _spend_condition(_face_value_list: Array, _element_list: Array) -> bool:
	return false


# Runs only when spending and charges > 0.
## Policy hook: applies the pool to the projected roll.
func _boost(_p: ProjectPatternEvent) -> void:
	pass


## Live charge count for the debug readout.
func state_readout() -> String:
	return str(charges)

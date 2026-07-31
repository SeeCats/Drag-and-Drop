extends RefCounted
class_name GameEvent

# Transient dispatch envelope.
# Deliberately NOT a Resource — events are runtime instances, never authored data.
# Two laws: events are consumed during dispatch and never stored (log copies, not references); effects never hold references to events (RefCounted has no cycle collector).

var trigger : Effect.Trigger
var dry : bool = false   # preview dispatch: effects must not touch their OWN state when set
var acted : Array = []   # dispatcher-filled: one {relic, trigger} per effect that fired


# The event judges: a bit-test against the effect's triggers mask + whatever declared conditions this event type understands.
## Does this effect apply to this event?
func matches(e: Effect) -> bool:
	return (e.triggers & (1 << trigger)) != 0 and _conditions_pass(e)


## Condition check hook; event subclasses override with their own fields.
func _conditions_pass(_e: Effect) -> bool:
	return true

extends RefCounted
class_name GameEvent

# Transient dispatch envelope.
# Deliberately NOT a Resource — events are runtime instances, never authored data.
# Two laws: events are consumed during dispatch and never stored (log copies, not references); effects never hold references to events (RefCounted has no cycle collector).

var trigger : Effect.Trigger

## preview dispatch: effects must not touch their OWN state when set
var dry : bool = false  

## dispatcher-filled: one {relic, trigger} per effect that fired
var acted : Array = []   
## token placements requested by effects.
var token_write_list : Array[TokenWrite]= []



# The event judges: a bit-test against the effect's trigger_list + whatever declared conditions this event type understands.
## Does this effect apply to this event?
func matches(effect: Effect) -> bool:
	return (effect.trigger_list & (1 << trigger)) != 0 and _conditions_pass(effect)


## Condition check hook; event subclasses override with their own fields.
func _conditions_pass(_effect: Effect) -> bool:
	return true

extends Effect
class_name ActionClock

# Clock GATE base: commits tick current_cooldown down, and the commit that reaches 0 calls _fire() and re-arms — tick→0→fire→reset, forever.
# clock_action "" = every commit ticks; a verb ("swap"/"rotate"/"pass") = only that verb ticks.
# Subclasses implement _fire() only — the payload; tick timing, the dry law, and the readout live here once.
# _fire() also runs during dry previews (so the DEAL subtext can show it); writing onto the event is safe, but a payload touching its OWN state must guard with event.dry.

@export var cooldown : int = 10          # qualifying commits per fire
@export var clock_action : String = ""   # "" = any commit ticks; a verb = only that verb
@export var current_cooldown : int = 0   # ticks remaining; author the start in the .tres


## Ticks the clock on qualifying commits; the tick that reaches 0 fires and re-arms.
func effect(event: GameEvent) -> bool:
	if event.trigger != Effect.Trigger.COMMIT:
		return false
	var c : CommitEvent = event
	var before : int = current_cooldown
	var cd_after : int = current_cooldown
	if (clock_action == "" or c.action.get("type", "") == clock_action) and cd_after > 0:
		cd_after -= 1
	var fires : bool = cd_after == 0
	if fires:
		_fire(c)
	if not c.dry:
		current_cooldown = cooldown if fires else cd_after
	return fires or current_cooldown != before


## Payload slot: runs on the commit whose tick reaches 0.
func _fire(_c: CommitEvent) -> void:
	pass


## Live cooldown for the debug readout.
func state_readout() -> String:
	return str(current_cooldown)

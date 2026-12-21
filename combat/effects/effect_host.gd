extends RefCounted
class_name EffectHost

# Deliberately NOT a Node — no tree lifecycle needed; 
# The controller owns one instance and feeds it events. 
# The host never touches game state: effects mutate the EVENT, and the calling seam applies results (unchanged law).

var effect_list : Array[Effect] = []   # acquisition order = application order


# Runtime state is an @export by project convention: the .tres value is the authored start.
## Duplicates an effect to the effect list. Always keeps the highest tier.
func add(effect: Effect, tier : int = -1) -> void:
	if effect.id == "":
		push_error("Effect has no id: %s" % effect.resource_path)
	var copy : Effect = effect.duplicate()
	if tier >=0:
		copy.tier = tier
	for other in effect_list:#checks if there is a higher tier mod
		if other.id == copy.id and other.active:
			if copy.tier > other.tier:
				other.active = false
			else:
				copy.active = false
			break
	effect_list.append(copy)


# Acquisition order; the EVENT judges; effects mutate the event; the calling seam applies results.
# `acted` records only effects that genuinely DID something (effect() returned true).
## Runs one event through every effect; trace = print each verdict.
func dispatch(event: GameEvent, trace: bool = false) -> GameEvent:
	for e in effect_list:
		var verdict : String
		if not e.active:
			verdict = "Effect not active higher tier exists %d" % e.tier
		elif event.matches(e):
			# Flag an error if guard fails
			var guard : String = _state_fingerprint(e) if event.dry and OS.is_debug_build() else ""
			var writes_before : int = event.token_write_list.size()
			var acted : bool = e.effect(event)
			for k in range(writes_before, event.token_write_list.size()):
				if event.token_write_list[k].source == "":
					event.token_write_list[k].source = e.id   # log provenance; appliers that tune a write keep the original author
			if acted:
				event.acted.append({"relic": e.id, "trigger": Effect.Trigger.keys()[event.trigger]})
				verdict = "ACTED"
			else:
				verdict = "matched, idle"
			if guard != "" and _state_fingerprint(e) != guard:
				push_error("[FX] DRY-DISPATCH VIOLATION: '%s' mutated its state during a %s preview — missing `if event.dry` guard in its effect()" % [e.id, Effect.Trigger.keys()[event.trigger]])
		else:
			verdict = _skip_reason(event, e)
		if trace:
			print("[FX %s] %s -> %s" % [Effect.Trigger.keys()[event.trigger], e.id, verdict])
	return event


## Ticks status durations down one planning phase; expired statuses self-remove.
func tick_statuses() -> void:
	for e in effect_list.duplicate():
		if e.duration > 0:
			e.duration -= 1
			if e.duration == 0:
				effect_list.erase(e)


## Active effect ids for the run log (statuses tagged with remaining duration).
func active_ids() -> Array:
	var out : Array = []
	for e in effect_list:
		if not e.active: continue
		out.append(e.id if e.duration == 0 else "%s_%d" % [e.id, e.duration])
	return out


# Suppressed (inactive) effects are omitted — they can't act, so they have no live state worth logging.
## Live state of each active effect ({id: state string}), for the per-round run log.
func state_dictionary() -> Dictionary:
	var out : Dictionary = {}
	for e in effect_list:
		if not e.active:
			continue
		var st : String = e.state_readout()
		if e.duration > 0:
			st += "(%d)" % e.duration
		if st != "":
			out[e.id] = st
	return out


# So the trace is never silent about non-matches.
## Names WHY an effect didn't match this event.
func _skip_reason(event: GameEvent, e: Effect) -> String:
	if (e.trigger_list & (1 << event.trigger)) == 0:
		return "skip (listens to %s)" % _trigger_names(e.trigger_list)
	return "skip (condition failed)"


## "COMMIT+PROJECT_PATTERN"-style readout of a trigger_list.
func _trigger_names(mask: int) -> String:
	var names : Array = []
	for i in Effect.Trigger.size():
		if mask & (1 << i):
			names.append(Effect.Trigger.keys()[i])
	return "+".join(names) if names.size() > 0 else "nothing"


# Exports + plain vars, all of them, so new relic state is covered with zero wiring; only computed around dry dispatches.
## Fingerprint of an effect's script state, for the tripwire.
func _state_fingerprint(e: Effect) -> String:
	var s : String = ""
	for p in e.get_property_list():
		if p.usage & PROPERTY_USAGE_SCRIPT_VARIABLE:
			s += "%s=%s;" % [p.name, e.get(p.name)]
	return s

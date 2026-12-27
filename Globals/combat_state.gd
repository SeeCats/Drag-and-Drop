##Fsm of the combat.
extends Rollables

# combat_state.gd
# Autoload as "CombatState"

enum State {
	INITIAL,            # sentinel — FSM starts here so the first real transition fires
	ROUND_START,        # roll dice, set monster pattern
	PLAYER_PLANNING,    # waiting for player to swap / rotate / end turn
	TURN_RESOLVING,     # apply anti, compute damage
	PLAYER_ATTACK,      # emit per-hit damage
	MONSTER_ATTACK,     # counter-attack
	WIN,                # monster dead
	LOSE,               # player dead
}

signal state_changed(from: State, to: State)
signal state_entered(state: State)
signal state_exited(state: State)

# Resolved outcome for the in-progress turn (from compute_outcome): {player:{...}, monster:{...}}.
var _outcome : Dictionary = {}

# Pause on entering each state — the FSM's pacing tempo (per-hit pacing is attack_stagger).
var beat : float = 0.1

var current_state : State = State.INITIAL:
	set(new_state):
		if new_state == current_state:
			return
		var old_state = current_state
		_exit_state(old_state)
		state_exited.emit(old_state)
		current_state = new_state         # doesn't re-trigger setter in Godot 4
		state_changed.emit(old_state, new_state)
		_enter_state(new_state)
		state_entered.emit(new_state)

# --- Public API ---

## Moves the FSM to new_state.
func transition_to(new_state: State) -> void:
	current_state = new_state

## Ends planning (called by the controller's commit).
func end_player_turn() -> void:
	if current_state == State.PLAYER_PLANNING:
		transition_to(State.TURN_RESOLVING)

# AD HOC: called by combat_rework.gd on combat load AND per gauntlet fight (the autoload FSM persists, e.g. stuck in LOSE after a defeat).
# TODO: replace with a thorough scene-start / run-reset flow.
## Resets the FSM and starts a fresh round.
func start() -> void:
	current_state = State.INITIAL   # force-exit whatever we were stuck in
	transition_to(State.ROUND_START)


# --- State enter handlers ---

## Routes each state to its enter handler.
func _enter_state(state: State) -> void:
	match state:
		State.ROUND_START:
			_on_round_start()
		State.PLAYER_PLANNING:
			pass  # waiting for input — nothing to do
		State.TURN_RESOLVING:
			_on_turn_resolving()
		State.PLAYER_ATTACK:
			_on_player_attack()
		State.MONSTER_ATTACK:
			_on_monster_attack()
		State.WIN:
			print("WIN")
			_on_win()
		State.LOSE:
			print("LOSE")
			_on_lose()


## Per-state cleanup hook (empty for now).
func _exit_state(_state: State) -> void:
	pass


# --- State logic (replaces the old operators) ---

# Lower round_start_priority runs first.
## Calls round_start() on every participant, in priority order.
func _on_round_start() -> void:
	await get_tree().create_timer(beat).timeout
	var participants = get_tree().get_nodes_in_group("round_participants")
	participants.sort_custom(func(a, b): return a.round_start_priority < b.round_start_priority)
	for p in participants:
		if p.has_method("round_start"):
			p.round_start()
	_advance(State.PLAYER_PLANNING)   # a round-start damage source (future DoT) can end it here


# Player roll = controller's committed current_player_pattern; monster roll = its current pattern, written into current_monster_pattern at round start.
## Resolves the whole turn once via the pure resolver.
func _on_turn_resolving() -> void:
	await get_tree().create_timer(beat).timeout
	_outcome = CurrentRoll.compute_outcome(CurrentRoll.current_player_pattern, CurrentRoll.current_monster_pattern,
		CurrentRoll.current_monster_extra_list, [], CurrentRoll.current_ledger_mods)
	RunLog.record_damage("monster", "hits", _outcome.player.total)   # the full ledger, overkill included (the replay stops at the kill)
	_advance(State.PLAYER_ATTACK)


## Replays the player's damage ledger onto the monster.
func _on_player_attack() -> void:
	await get_tree().create_timer(beat).timeout
	await _apply_attack(Combatants.monster, _outcome.player, GlobalSignal.player_attacked, GlobalSignal.player_missed)
	_advance(State.MONSTER_ATTACK)   # death (either side) caught in _advance


## Replays the monster's damage ledger onto the player.
func _on_monster_attack() -> void:
	await get_tree().create_timer(beat).timeout
	RunLog.record_damage("player", "hits", _outcome.monster.total)   # only reached when the monster survived (kill-skip)
	await _apply_attack(Combatants.player, _outcome.monster, GlobalSignal.monster_attacked, GlobalSignal.monster_missed)
	_advance(State.ROUND_START)   # death (either side) caught in _advance


# For damage applied outside the normal state flow (round-start chip procs killing during the transition into planning).
# Both alive → transition_to(current) is a no-op (same-state guard).
# Call DEFERRED from seams, never mid-transition (same re-entrancy rule as the controller's _on_victory).
## Re-runs the death gate for the current state.
func check_boundary() -> void:
	_advance(current_state)


# Reads HP from the live combatants so death is detected from ANY state (round-start DoT, mid-attack kill, or a plain attack) and routed the same way.
# Player is checked first, so a mutual kill (both at 0) resolves to LOSE — a designed tie/retreat model is deferred until effects exist.
## The single transition gate: routes to LOSE/WIN on a death, else to next_state.
func _advance(next_state: State) -> void:
	if _is_dead(Combatants.player):
		transition_to(State.LOSE)
	elif _is_dead(Combatants.monster) and next_state == State.PLAYER_ATTACK:
		transition_to(State.PLAYER_ATTACK)   # owner 12-21: a commit-time KO still plays the player's hits (overkill only); revive / win come after, and the counter is skipped
	elif _is_dead(Combatants.monster):
		if Combatants.monster.try_revive():
			# The KO still counts as a kill for the turn: the counter-attack is skipped.
			transition_to(State.ROUND_START if next_state == State.MONSTER_ATTACK else next_state)
		else:
			transition_to(State.WIN)
	else:
		transition_to(next_state)


## True when a combatant exists and its HP has hit 0.
func _is_dead(combatant: Character) -> bool:
	return is_instance_valid(combatant) and combatant.hp and combatant.hp.current_hp <= 0


# Application is a verbatim replayer; effects only ever touch ledger construction in the resolver.
# Misses first, then one hit per ledger entry; the per-hit signals are juice only.
# The monster's replay bails the instant the player is dead; the player's plays every hit (HP clamps at 0, Hp.overkill counts the rest).
## Replays one side's damage ledger on the target, staggered.
func _apply_attack(target: Character, side: Dictionary, hit_signal: Signal, miss_signal: Signal) -> void:
	if not is_instance_valid(target) or not target.hp:
		return
	for i in side.misses:
		miss_signal.emit()
		await get_tree().create_timer(CurrentRoll.attack_stagger).timeout
	var plain : int = side.ledger.size() - side.get("extra_count", 0)   # extra hits (after anti) were never blocked
	for i in side.ledger.size():
		if _is_dead(target) and target == Combatants.player:
			break   # the monster's replay stops at the player's death; the player's plays out on a dead monster as overkill (owner 12-21)
		var amount : int = side.ledger[i]
		target.hp.take_damage(amount)
		_publish_hit(hit_signal, amount, side.blocked if i < plain else 0)
		hit_signal.emit()
		await get_tree().create_timer(CurrentRoll.attack_stagger).timeout


## Publishes one hit's amount + block for the damage-number zone, on the side the signal belongs to.
func _publish_hit(hit_signal: Signal, amount: int, blocked: int) -> void:
	if hit_signal == GlobalSignal.player_attacked:
		CurrentRoll.player_damage = amount
		CurrentRoll.player_blocked = blocked
	else:
		CurrentRoll.monster_damage = amount
		CurrentRoll.monster_blocked = blocked


# The gauntlet respawn is controller-owned (combat_rework._on_victory, fired deferred off state_changed), so the FSM does no scene work here.
## Minimal beat on WIN.
func _on_win() -> void:
	await get_tree().create_timer(beat).timeout

# Retreat / run-reset is a later step.
## Terminal: lands here and stops (phase shows "defeat").
func _on_lose() -> void:
	await get_tree().create_timer(beat).timeout

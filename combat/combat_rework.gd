extends Control
class_name CombatRework
# Controller for the reworked combat UI
#
# Owns the player's dice and talks to the rest through OUT and IN
#   OUT  render()        -- state -> widgets (DiceSlot.set_*, chips, DEAL, rings)
#   IN   request_*(...)  -- intents from the input layer -> mutate state -> render()
# Some helpers live on CurrentRoll (get_pattern_from_dice + compute_outcome).

## list of monster's token (base, mult, anti)
var _monster_token_list : Array[Token] = [Token.new(), Token.new(), Token.new()]
## list of player's token on slot (base, mult, anti)
var _player_slot_token_list : Array[Token] = [Token.new(), Token.new(), Token.new()]

## this run's live dice (copies of player_data's dice; value/element/token ride each dice)
var _run_dice_list : Array[DiceResource] = []

## List of dice's gamble true or not.
var _pending : Array[bool] = [false, false, false]

## round-start dice arrangement, for Cancel (refs — moves rearrange dice, never mutate them mid-planning)
var _snapshot_dice_list : Array[DiceResource] = []

## The move the player made this turn, for the run log; reset to "pass" each planning phase.
var _turn_action : Dictionary = {"type": "pass"}

# --- HP fallbacks: used only until the spawned entities' Hp nodes resolve ---
var _monster_hp : int = 14
var _monster_max_hp : int = 14
var _player_hp : int = 20
var _player_max_hp : int = 20
var _monster : Monster            # spawned from a MonsterResource; the rework reads its pattern + hp
var _player : PlayerCharacter     # lean entity; the rework reads its hp (mirrors _monster)
@export var player_data : PlayerResource

# ---view refs (legacy screen; bound in _bind_view, which other screens override) ---
## list of slots(base, mult, anti)
var _slot_list : Array[DiceSlot] = []
var _monster_icon_list : Array = []
var _chip_row : ChipRow
var _damage_preview : DamagePreview
var _scouter_ring : RadialBar
var _monster_texture : TextureRect
var _hp_ring : RadialBar
var _hp_text : RichTextLabel
var _phase_label : RichTextLabel
var _cancel_button : Button
var _confirm_button : Button


## Finds this screen's widgets and hooks its buttons (subclass screens override).
func _bind_view() -> void:
	_slot_list = [%BaseSlot, %MultSlot, %AntiSlot]
	_monster_icon_list = [%MonsterBaseIcon, %MonsterMultIcon, %MonsterAntiIcon]
	_chip_row = %ChipRow
	_damage_preview = %DamagePreview
	_scouter_ring = %ScouterRing
	_monster_texture = %MonsterTexture
	_hp_ring = %HpRing
	_hp_text = %HpText
	_phase_label = %PhaseLabel
	_cancel_button = %CancelButton
	_confirm_button = %ConfirmButton
	_cancel_button.pressed.connect(cancel)
	_confirm_button.pressed.connect(commit)


## Boot: wire signals, grant debug effects, spawn everything, start the FSM.
func _ready() -> void:
	_bind_view()
	GlobalSignal.updated_roll.connect(render, CONNECT_DEFERRED)
	CombatState.state_changed.connect(_on_state_changed)
	for e in debug_effect_list:
		_fx.add(e)   # debug grants — must precede the first seam roll (planning entry)
	_grant_base_mods()   # the always-on kit: every modifier .tres flagged base_mod
	for grant in RunState.granted_list:
		_fx.add(grant.effect, grant.tier)   # run-acquired mods re-enter each room's registry
	_build_run_dice()
	roll_dice(true)  # boot roll: faces for the pre-FSM render only; the seam does not run
	_snapshot()
	Encounter.current_monster_order = 0   # legacy gauntlet start (direct combat launch only)
	_spawn_monster()
	_spawn_player()
	add_child(CombatSfx.new())   # combat hit/miss SFX (replaces the deleted legacy combat_ui.gd audio)
	_spawn_starfield()           # decorative downward starfield behind everything
	if not RunState.active:
		RunLog.begin_run(_player.hp.max_hp, _fx.active_ids())   # legacy logging; voyage runs begin in RunState.start_run
	_log_begin_fight()
	render()
	_sync_rings_exact()   # baseline so rings show real HP before the first planning preview
	CombatState.start()   # drive the FSM from the rework (was only kicked by legacy combat_ui.gd)


# === OUT channel: state -> widgets =========================================
## Repaints every widget from current state.
func render() -> void:
	_push_view(_resolve())


## Pushes the resolved preview into this screen's widgets (subclass screens override).
func _push_view(r: Dictionary) -> void:
	_push_dice()
	_push_token()
	_chip_row.set_roll(_monster_pattern())
	_push_deal(r)
	_push_subtext(r)
	_push_rings(r)
	_push_phase()



## Pushes each die's value and element into its slot, token-decorated.
func _push_dice() -> void:
	for i in _slot_list.size():
		if _pending[i]:
			_slot_list[i].set_unknown()      # the gamble: "?" until commit
		else:
			var die : DiceResource = _run_dice_list[i]
			_slot_list[i].set_value(die.current_value)          # raw roll (drag restores read it)
			_slot_list[i].set_value_text(_face_text(i, die))    # decorated display
		_slot_list[i].set_element(_run_dice_list[i].element)


## The face string for a die.
func _face_text(_i: int, die: DiceResource) -> String:
	return str(die.current_value)

## push the token on player
func _push_token() -> void:
	for i in _run_dice_list.size():
		_slot_list[i].dice_token = _run_dice_list[i].current_token
		_slot_list[i].slot_token = _player_slot_token_list[i]
		_monster_icon_list[i].apply_token(_monster_token_list[i]) 


# A single number when exact, "low~high" when a swap gamble is staged.
# Deterministic commit-reactions (a staged rotate's heal, a ready commit-blast) preview on the subtext line.
## Updates the DEAL readout.
func _push_deal(r: Dictionary) -> void:
	_damage_preview.value = _range_str(r.deal[0], r.deal[1])
	var subtext : String = "exact" if r.deal[0] == r.deal[1] else "gamble"
	var ev : CommitEvent = _preview_commit()
	if _player and _player.hp:
		if ev.hp_delta > 0:
			var heal : int = clampi(ev.hp_delta, 0, _player.hp.max_hp - _player.hp.current_hp)
			if heal > 0:
				subtext += " · +%d hp" % heal
		elif ev.hp_delta < 0:
			subtext += " · -%d hp" % mini(-ev.hp_delta, _player.hp.current_hp)   # a staged detonation warns exactly
	if ev.monster_damage > 0:
		subtext += " · +%d dmg" % ev.monster_damage
	_damage_preview.subtext = subtext


# Effects only mutate the event, never the game, so this preview is exact for free.
## Dry-runs the commit seam for the staged action and returns the event.
func _preview_commit() -> CommitEvent:
	var ev := CommitEvent.new()
	ev.trigger = Effect.Trigger.COMMIT
	ev.action = _turn_action
	_stamp_board(ev)
	ev.monster_hp = _monster.hp.current_hp if is_instance_valid(_monster) and _monster.hp else 0
	ev.dry = true   # dry-dispatch law: stateful effects must not gain/spend/tick from a preview
	_fx.dispatch(ev)   # silent: previews would spam the trace
	return ev


# Random cells in the returned writes are a dry roll, not the commit's: show write.target_text, never the index, for those.
## Dry-runs the commit seam for the staged move and returns the tokens it would place (appliers included).
func _preview_placements() -> Array[TokenWrite]:
	var ev : CommitEvent = _preview_commit()
	if ev.token_write_list.is_empty():
		return []
	ev.trigger = Effect.Trigger.STAGED_WRITES
	_fx.dispatch(ev)   # still dry: appliers stamp pips onto the writes
	return ev.token_write_list


## Updates the slot subtexts: per-hit, hits, defense ("?" if anti pending).
func _push_subtext(r: Dictionary) -> void:
	_slot_list[0].set_subtext("%s/hit" % _range_str(r.per_hit[0], r.per_hit[1]))
	_slot_list[1].set_subtext("x%s hits" % _range_str(r.hits[0], r.hits[1]))
	var anti_str : String = "?" if _pending[2] else str(_run_dice_list[2].current_value)
	_slot_list[2].set_subtext("%s -%s" % [_defense_word(_run_dice_list[2].element), anti_str])


## Maps an element to its defense word (armor / evade / strip).
func _defense_word(element: Rollables.Element) -> String:
	match element:
		Rollables.Element.RED: return "armor"
		Rollables.Element.GREEN: return "evade"
		Rollables.Element.BLUE: return "strip"
		_: return ""


# Bright = sure survivors, middle = uncertain (gamble range), dim = sure loss.
## Updates the HP rings and the hp text.
func _push_rings(r: Dictionary) -> void:
	# Planning: rings show the 3-band gamble preview.
	# Resolving/over: the rings are driven by hp_changed tweens (live drain), so render() leaves them alone here and only updates text.
	var mhp : int = _monster.hp.current_hp if _monster and _monster.hp else _monster_hp
	var mmax : int = _monster.hp.max_hp if _monster and _monster.hp else _monster_max_hp
	var php : int = _player.hp.current_hp if _player and _player.hp else _player_hp
	var pmax : int = _player.hp.max_hp if _player and _player.hp else _player_max_hp
	if CombatState.current_state == CombatState.State.PLAYER_PLANNING:
		_scouter_ring.set_hp_range(mhp, r.deal[0], r.deal[1], mmax)
		_hp_ring.set_hp_range(php, r.take[0], r.take[1], pmax)
		var monster_lo : int = maxi(mhp - r.deal[1], 0)
		var monster_hi : int = maxi(mhp - r.deal[0], 0)
		_hp_text.text = "[center]hp %d → %s[/center]" % [mhp, _range_str(monster_lo, monster_hi)]
	else:
		_hp_text.text = "[center]hp %d[/center]" % mhp


# The live-drain baseline at resolve start.
## Snaps both rings to live HP with no preview bands.
func _sync_rings_exact() -> void:
	if _monster and _monster.hp:
		_scouter_ring.set_hp_range(_monster.hp.current_hp, 0, 0, _monster.hp.max_hp)
	if _player and _player.hp:
		_hp_ring.set_hp_range(_player.hp.current_hp, 0, 0, _player.hp.max_hp)


# Skipped during planning (preview owns the rings) and round start (regen would fire a no-op flash).
## Tweens the monster ring as damage lands.
func _on_monster_hp_changed(current: int, _maximum: int) -> void:
	if CombatState.current_state in [CombatState.State.PLAYER_PLANNING, CombatState.State.ROUND_START]:
		return
	_scouter_ring.tween_to(current)
	_hp_text.text = "[center]hp %d[/center]" % current


## Tweens the player ring as damage lands.
func _on_player_hp_changed(current: int, _maximum: int) -> void:
	if CombatState.current_state in [CombatState.State.PLAYER_PLANNING, CombatState.State.ROUND_START]:
		return
	_hp_ring.tween_to(current)


## Updates the phase label (state word + fight number).
func _push_phase() -> void:
	_phase_label.text = "%s · fight %d" % [_phase_word(CombatState.current_state), Encounter.current_monster_order + 1]


## Per-transition housekeeping: fresh hand, logging, ring sync, repaint.
func _on_state_changed(from, to) -> void:
	if from == CombatState.State.PLAYER_PLANNING:
		_fx.tick_statuses()   # status durations are FSM-clocked: one planning phase spent
	if to == CombatState.State.PLAYER_PLANNING:
		move_done = false
		_round_open = false
		_fight_round += 1
		_rebuild_dice_faces()   # dice mods (incl. conditional ones read at round start) reshape the faces first
		_roll_board_tokens()    # die-valued tokens re-roll at round start
		roll_dice()          # fresh hand each round (face_value_list reroll; element_list persist), then snapshot it
		_land_monster_placements()   # after the roll seam, so a monster token overwrites the player's on that cell
		_fire_monster_seam(Effect.Trigger.MONSTER_LAND)
		_publish_monster_pattern()
		_snapshot()          # cancel restores THIS round's rolled hand
		_turn_action = {"type": "pass"}   # default; a swap/rotate overwrites it
		RunLog.begin_round(_dice_snapshot(), CurrentRoll.current_monster_pattern.duplicate(),
			_player.hp.current_hp, _monster.hp.current_hp)
		_round_open = true
		for entry in _pending_round_events:
			RunLog.record_event(entry)   # roll-seam events fired before the round opened
		_pending_round_events.clear()
		RunLog.record_state(_fx.state_dictionary())   # replaces the retired on-screen readout
	elif to == CombatState.State.TURN_RESOLVING:
		_sync_rings_exact()   # snap rings off the preview to live HP; per-hit tweens drain from here
	elif to == CombatState.State.ROUND_START:
		# PLAYER_ATTACK -> ROUND_START only happens on a revive's counter-skip — that round still needs closing.
		if from in [CombatState.State.MONSTER_ATTACK, CombatState.State.PLAYER_ATTACK]:
			RunLog.record_result(_player.hp.current_hp, _monster.hp.current_hp)   # round survived → log it
			_tick_board()   # tokens age at round end, so a 1-round token stays up (and shown) through the resolve it shaped
	elif to == CombatState.State.WIN:
		RunLog.record_result(_player.hp.current_hp, _monster.hp.current_hp)
		RunLog.end_fight(_player.hp.current_hp)
		_on_victory.call_deferred()   # deferred so we don't re-enter the FSM mid-transition
	elif to == CombatState.State.LOSE:
		RunLog.record_result(_player.hp.current_hp, _monster.hp.current_hp)
		RunLog.end_fight(_player.hp.current_hp)
		RunLog.end_run("died", _monster.monster_name)
		RunState.end_run()
		_return_to_menu.call_deferred()
	render()          # repaint chips/deal/dice/phase/text each transition (rings are tween-driven in resolve)


## Maps an FSM state to its status-bar word.
func _phase_word(state: int) -> String:
	match state:
		CombatState.State.PLAYER_PLANNING: return "planning"
		CombatState.State.ROUND_START: return "round start"
		CombatState.State.TURN_RESOLVING, CombatState.State.PLAYER_ATTACK, CombatState.State.MONSTER_ATTACK: return "resolving"
		CombatState.State.WIN: return "victory"
		CombatState.State.LOSE: return "defeat"
		_: return "—"


# The swapped-in die rerolls at commit, so it's marked pending (the gamble).
## Stages a swap between two slots.
func request_swap(source_slot: int, target_slot: int) -> void:
	_swap(_run_dice_list, source_slot, target_slot)   # the die moves whole: value, element, token ride
	_pending[target_slot] = true
	_turn_action = {"type": "swap", "from": source_slot, "to": target_slot}
	move_done = true
	render()


# No reroll, no gamble.
# drop_global = the release point, so the dragged die's value visibly settles from where the player let go.
## Stages a rotate: cycles the row so the dragged die lands on tgt.
func request_rotate_to(src: int, tgt: int, drop_global: Vector2) -> void:
	var n : int = _run_dice_list.size()
	var shift : int = ((tgt - src) % n + n) % n
	var rests : Array[Vector2] = []
	for s in _slot_list:
		rests.append(s.dice.global_position)   # capture before render/flights
	_shift_right(_run_dice_list, shift)
	_turn_action = {"type": "rotate", "from": src, "to": tgt}
	move_done = true
	render()
	_animate_rotate(shift, tgt, drop_global, rests)


# Values are final after render(), so each die flies in from its value's source slot; a wrap jump (>1 column) arcs over the row instead of teleporting.
# The drop target's die instead settles in from the release point — the dragged die visibly landing where it was put.
## Plays the rotate flight animation (FLIP).
func _animate_rotate(shift: int, tgt: int, drop_global: Vector2, rests: Array[Vector2]) -> void:
	var n : int = _slot_list.size()
	for i in n:
		if i == tgt:
			_slot_list[i].dice.fly_from(drop_global - _slot_list[i].dice.size / 2, 0.0)
			continue
		var src : int = (i - shift + n) % n
		var arc : float = _slot_list[i].dice.size.y * 1.2 if absi(i - src) > 1 else 0.0
		_slot_list[i].dice.fly_from(rests[src], arc)


## Resets this turn's planning back to the round-start hand.
func cancel() -> void:
	if CombatState.current_state != CombatState.State.PLAYER_PLANNING:
		return   # buttons act only during planning
	_reset_pending()
	_run_dice_list = _snapshot_dice_list.duplicate()
	_turn_action = {"type": "pass"}   # cancelled → back to no move for the log
	move_done = false
	render()


## Commits the turn: reveal the gamble, publish the roll, end planning.
func commit() -> void:
	if CombatState.current_state != CombatState.State.PLAYER_PLANNING:
		return   # buttons act only during planning
	for i in _pending.size():
		if _pending[i]:
			var die : DiceResource = _run_dice_list[i]
			die.current_value = die.roll(die.current_value)   # the gamble reroll uses the die's own pool
	if _turn_action.get("type") == "swap":
		_turn_action["rerolled"] = _run_dice_list[_turn_action["to"]].current_value   # the gamble reveal
	_reset_pending()
	_fire_commit_event()   # BEFORE the publish: lucky upgrades must land on the dice first; reactions fire on COMMIT, not staging, so Cancel can't farm them
	render()
	CurrentRoll.current_player_pattern = _project(_face_values(), _elements(), true)   # publish through the projection seam
	CurrentRoll.current_min_list = _player_min_list()   # floor-at-own-minimum for this round's resolve
	RunLog.record_player_min(CurrentRoll.current_min_list.duplicate())
	CurrentRoll.current_ledger_mods = _ledger_mods()
	RunLog.record_ledger_mods(CurrentRoll.current_ledger_mods.duplicate(true))
	_publish_monster_pattern()
	RunLog.record_monster_roll(CurrentRoll.current_monster_pattern.duplicate(), CurrentRoll.current_monster_extra_list.duplicate())   # what actually resolves
	_fire_monster_seam(Effect.Trigger.MONSTER_COMMIT)   # after the publish: commit-time growth counts from next round
	RunLog.record_action(_turn_action, _dice_snapshot())
	CombatState.end_player_turn()


# Commit blasts hit the monster here (pre-resolution); a kill is caught by the FSM's death check at the next state boundary, same as round-start chip damage.
## The commit seam: dispatch, apply the accumulators, log actual deltas.
func _fire_commit_event() -> void:
	var ev := CommitEvent.new()
	ev.trigger = Effect.Trigger.COMMIT
	ev.action = _turn_action
	_stamp_board(ev)
	ev.monster_hp = _monster.hp.current_hp if is_instance_valid(_monster) and _monster.hp else 0
	_fx.dispatch(ev, effect_trace)
	for upgrade in ev.face_upgrade_list:
		_run_dice_list[upgrade.slot].current_value = upgrade.value   # Lucky is never spent (owner 12-09)
	if not ev.token_write_list.is_empty():
		ev.trigger = Effect.Trigger.STAGED_WRITES   # appliers tune commit writes the same way they tune roll writes
		_fx.dispatch(ev, effect_trace)
		_apply_token_write_list(ev)   # after the upgrades (so a fresh token isn't spent) and before both publishes (so an overwrite counts this round)
	if ev.acted.is_empty():
		return
	var entry : Dictionary = {"trigger": "COMMIT", "acted": ev.acted}
	_log_writes(entry, ev)   # after the apply: dice-sized pips are rolled there
	if not ev.face_upgrade_list.is_empty():
		entry["face_upgrades"] = ev.face_upgrade_list.duplicate(true)
	if ev.hp_delta != 0 and _player and _player.hp:
		var before : int = _player.hp.current_hp
		_player.hp.current_hp += ev.hp_delta
		entry["delta_player_hp"] = _player.hp.current_hp - before
		RunLog.record_damage("player", "commit", -ev.hp_delta)   # heals are negative: ignored
	if ev.monster_damage > 0 and _monster and _monster.hp:
		var m_before : int = _monster.hp.current_hp
		_monster.hp.take_damage(ev.monster_damage)
		entry["delta_monster_hp"] = _monster.hp.current_hp - m_before
		RunLog.record_damage("monster", "commit", ev.monster_damage)
	RunLog.record_event(entry)


# Effect system: the machinery (dispatch loop, trace, dry tripwire) lives in EffectHost.
# The controller owns one instance, builds seam events, and applies their results to the world.
# Seams compose the trace flag: real dispatches pass effect_trace, previews pass nothing (silent).
@export var debug_effect_list : Array[Effect] = []   # drag relic/status .tres here (debug grants until a reward flow exists)
@export var effect_trace : bool = false          # console forensics: prints every dispatch's match/skip story

## registry + dispatch + tripwire + ticking
var _fx : EffectHost = EffectHost.new()          

## one swap/rotate per turn (owner-side; TrayInput asks)
var move_done : bool = false                    

## rounds played in the current fight (1 = the fight's first round; generators' fight-start trigger)
var _fight_round : int = 0
## true from begin_round until the round's result is logged (token-death logs route by it)
var _round_open : bool = false
## this fight's Random-pair face picks (mod id → face indices); cleared when a fight starts
var _pair_picks : Dictionary = {}

## seam events fired before begin_round; flushed after it
var _pending_round_events : Array = []           


# Runs inside every preview trial, so effects onlt read state
# publish=true only on the commit publish: 
## Projects dice into a roll through the PROJECT_PATTERN seam.
func _project(face_value_list: Array, element_list: Array, publish: bool = false) -> Array:
	var pattern : Array = CurrentRoll.get_pattern_from_dice(face_value_list, element_list)
	var ev := ProjectPatternEvent.new()
	_stamp_board(ev)
	ev.trigger = Effect.Trigger.PROJECT_PATTERN
	# ev.face_value_list carries the TRIAL faces; ev.dice_list carries the real dice — pattern effects must read faces from the event, never from dice_list.current_value.
	ev.face_value_list.assign(face_value_list)
	ev.element_list = element_list
	ev.pattern = pattern
	_fx.dispatch(ev, effect_trace and publish)   # trace the publish; preview trials would spam
	if publish and not ev.acted.is_empty():
		RunLog.record_event({"trigger": "PROJECT_PATTERN", "acted": ev.acted, "roll": pattern.duplicate()})
	return pattern


# Input asks, the owner decides, effects veto.
## Asks the effect system whether a swap may happen.
func can_swap() -> bool:
	var ev := MoveEvent.new()
	ev.trigger = Effect.Trigger.MOVE_GATE
	ev.verb = "swap"
	_fx.dispatch(ev, effect_trace)
	if not ev.allowed:
		print("swap denied")
		RunLog.record_event({"trigger": "MOVE_GATE", "denied": "swap", "acted": ev.acted})
	return ev.allowed


# --- helpers ---------------------------------------------------------------
# Planning-entry roll = the reroll seam: PRE_ROLL mask → base roll → POST_ROLL ops → REROLLED reactions → seam applies accumulators.
# Base-roll instances enter the record tagged source "base", effect ops tag "op"; reactions declare which count via condition_include_base.
# plain = face_value_list only, NO seam: the _ready boot roll (dice need faces before the FSM starts, no monster exists, and the planning-entry roll replaces it).
## Rolls a fresh hand through the roll seam.
func roll_dice(plain: bool = false) -> void:
	if plain:
		for die in _run_dice_list:
			die.current_value = die.roll(die.current_value)
		_reset_pending()
		return
	var ev := RollEvent.new()
	_stamp_board(ev)
	ev.first_round = _fight_round == 1
	for _i in _run_dice_list.size():
		ev.base_mask.append(true)
	ev.trigger = Effect.Trigger.PRE_ROLL
	_fx.dispatch(ev, effect_trace)
	for i in _run_dice_list.size():
		if ev.base_mask[i]:
			ev.reroll_slot(i, "base")
	ev.trigger = Effect.Trigger.POST_ROLL
	_fx.dispatch(ev, effect_trace)
	ev.trigger = Effect.Trigger.REROLLED
	_fx.dispatch(ev, effect_trace)
	ev.trigger = Effect.Trigger.STAGED_WRITES
	_fx.dispatch(ev, effect_trace)
	var roll_entry : Dictionary = _apply_roll_reactions(ev)
	_apply_token_write_list(ev)
	if not roll_entry.is_empty():
		_log_writes(roll_entry, ev)   # the entry is already buffered; it fills in by reference
	_reset_pending()
	

# Round-start chip damage goes straight to the monster's Hp; the FSM's death check catches a kill at the next state boundary.
# Log events are buffered because begin_round hasn't opened the round yet.
## Applies the roll seam's accumulators and returns the buffered log entry ({} when nothing acted).
func _apply_roll_reactions(ev: RollEvent) -> Dictionary:
	if ev.acted.is_empty():
		return {}
	var entry : Dictionary = {"trigger": "ROLL", "acted": ev.acted, "rerolled": ev.rerolled.duplicate(true)}
	if ev.monster_damage > 0 and _monster and _monster.hp:
		var before : int = _monster.hp.current_hp
		_monster.hp.take_damage(ev.monster_damage)
		entry["delta_monster_hp"] = _monster.hp.current_hp - before
		RunLog.record_damage("monster", "round_start", ev.monster_damage, true)   # lands before this round opens
		if _monster.hp.current_hp <= 0:
			CombatState.check_boundary.call_deferred()   # chip-kill between boundaries: don't leave a dead round waiting for a commit
	_pending_round_events.append(entry)
	return entry


##  Applies an event's token writes to the board.
func _apply_token_write_list(event: GameEvent)->void:
	for write in event.token_write_list:
		var cell : Token
		match write.row:
			TokenWrite.Row.DICE:
				cell = _run_dice_list[write.index].current_token
			TokenWrite.Row.SLOT:
				cell = _player_slot_token_list[write.index]
			TokenWrite.Row.MONSTER:
				cell = _monster_token_list[write.index]
		if not cell.is_empty():
			write.replaced = cell.glyph.id
			_fire_token_death(cell, write)   # reactions may change the incoming write before it lands
		cell.glyph = write.glyph
		cell.duration = write.duration
		cell.bonus_mult = write.bonus_mult
		cell.lucky = write.lucky
		var die_size : int = write.glyph.die_size + write.die_size_bonus if write.glyph.die_size > 0 and not write.flat_value else 0
		cell.die_size = die_size
		if die_size > 0:
			cell.bonus_pips = write.pips + write.bonus_pips   # suffix pips ride on top of every roll
			cell.pips = _roll_token(die_size, 1 if cell.lucky else 0) + cell.bonus_pips
		else:
			cell.bonus_pips = 0
			cell.pips = write.glyph.base_pips + write.pips + write.bonus_pips
		write.pips = cell.pips   # the log reads the landed value


# Overwrite rule (owner 11-12): reactions change the incoming write or pay damage; they never add a token.
## Fires the TOKEN_DEATH reactions for a token about to be overwritten, then applies their damage.
func _fire_token_death(old: Token, write: TokenWrite) -> void:
	var ev := TokenDeathEvent.new()
	ev.trigger = Effect.Trigger.TOKEN_DEATH
	_stamp_board(ev)
	ev.row = write.row
	ev.index = write.index
	ev.old_glyph = old.glyph
	ev.old_pips = old.pips
	ev.write = write
	_fx.dispatch(ev, effect_trace)
	var delta : int = 0
	if ev.monster_damage > 0 and is_instance_valid(_monster) and _monster.hp:
		var before : int = _monster.hp.current_hp
		_monster.hp.take_damage(ev.monster_damage)
		delta = _monster.hp.current_hp - before
		RunLog.record_damage("monster", "token_death", ev.monster_damage, not _round_open)
		if _monster.hp.current_hp <= 0:
			CombatState.check_boundary.call_deferred()
	if ev.acted.is_empty():
		return
	var entry : Dictionary = {"trigger": "TOKEN_DEATH", "acted": ev.acted, "old": old.glyph.id, "new": write.glyph.id, "delta_monster_hp": delta}
	if _round_open:
		RunLog.record_event(entry)   # commit-time overwrite: inside the round
	else:
		entry["between_rounds"] = true   # round-start overwrite: lands before this round's hp_before
		_pending_round_events.append(entry)


## One die-valued token roll: the best of 1 + extra draws on 1..die_size.
func _roll_token(die_size: int, extra: int, floor_raise: int = 0) -> int:
	var best : int = 0
	for _i in 1 + extra:
		best = maxi(best, randi_range(mini(1 + floor_raise, die_size), die_size))
	return best


# Round start: every die-valued token re-rolls in full view; TOKEN_ROLL effects raise floors, add luck, or hold the old value.
## Re-rolls the board's die-valued tokens (Mark, Anti mark, Volatility).
func _roll_board_tokens() -> void:
	var ev := TokenRollEvent.new()
	ev.trigger = Effect.Trigger.TOKEN_ROLL
	_stamp_board(ev)
	for row in [TokenWrite.Row.DICE, TokenWrite.Row.SLOT, TokenWrite.Row.MONSTER]:
		var tokens : Array[Token] = ev.row_tokens(row)
		for i in tokens.size():
			if tokens[i].die_size > 0:
				ev.entry_list.append({"token": tokens[i], "row": row, "index": i, "floor_raise": 0,
					"extra_lucky": 1 if tokens[i].lucky else 0, "keep_if_lower": false})
	if ev.entry_list.is_empty():
		return
	_fx.dispatch(ev, effect_trace)
	for entry in ev.entry_list:
		var token : Token = entry.token
		var rolled : int = _roll_token(token.die_size, entry.extra_lucky, entry.floor_raise) + token.bonus_pips
		if not (entry.keep_if_lower and rolled < token.pips):
			token.pips = rolled


## Puts this round's monster tokens on the board through the write door and buffers a log entry.
func _land_monster_placements() -> void:
	if not _monster or not _monster.round_pattern or _monster.round_pattern.placement_list.is_empty():
		return
	var ev := GameEvent.new()
	for placement in _monster.round_pattern.placement_list:
		if not placement or not placement.glyph:
			continue   # half-authored entry in the inspector
		ev.token_write_list.append(placement.to_write())
	_apply_token_write_list(ev)
	_pending_round_events.append({"trigger": "MONSTER_PLACE", "landed": _describe_writes(ev.token_write_list)})


# DICE-row writes also name the die, since a die token travels with its die on later swaps.
## Log form of token writes after they land: cell, glyph, pips, plus provenance (source, target rule, random, die, replaced).
func _describe_writes(write_list: Array[TokenWrite]) -> Array:
	var out : Array = []
	for write in write_list:
		var entry : Dictionary = {"row": TokenWrite.Row.keys()[write.row], "index": write.index,
			"glyph": write.glyph.id, "pips": write.pips}
		if write.source != "":
			entry["source"] = write.source
		if write.target_rule != "":
			entry["target"] = write.target_rule
			entry["random"] = write.random
		if write.row == TokenWrite.Row.DICE and write.index < _run_dice_list.size():
			entry["die"] = Rollables.Element.keys()[_run_dice_list[write.index].element]
		if write.replaced != "":
			entry["replaced"] = write.replaced
		out.append(entry)
	return out


## Adds an applied event's landings and fizzles to its log entry.
func _log_writes(entry: Dictionary, ev: GameEvent) -> void:
	var landed : Array = _describe_writes(ev.token_write_list)
	if not landed.is_empty():
		entry["landed"] = landed
	if not ev.fizzle_list.is_empty():
		entry["fizzled"] = ev.fizzle_list.duplicate(true)


# LAND fires before begin_round opens the round, so its log entry is buffered; COMMIT logs straight into the open round.
## A real monster seam (MONSTER_LAND / MONSTER_COMMIT): interpreters stage lasting state and token writes; the seam applies them.
func _fire_monster_seam(trigger: Effect.Trigger) -> void:
	if not is_instance_valid(_monster) or not _monster.round_pattern:
		return
	var ev := MonsterSeamEvent.new()
	ev.trigger = trigger
	_stamp_board(ev)
	ev.value_list.assign(_monster.live_value_list)
	ev.color_list = _monster.live_color_list.duplicate()
	_monster.fx.dispatch(ev, effect_trace)
	for element in ev.color_bonus_delta:
		_monster.color_bonus[element] = _monster.color_bonus.get(element, 0) + ev.color_bonus_delta[element]
	_apply_token_write_list(ev)
	if ev.acted.is_empty():
		return
	var entry : Dictionary = {"trigger": Effect.Trigger.keys()[trigger], "acted": ev.acted, "color_bonus": _monster.color_bonus.duplicate()}
	_log_writes(entry, ev)
	if trigger == Effect.Trigger.MONSTER_LAND:
		_pending_round_events.append(entry)
	else:
		RunLog.record_event(entry)


## Ages every board token one round; expired tokens become empty.
func _tick_board() -> void:
	for row_list in [_dice_tokens(), _player_slot_token_list, _monster_token_list]:
		for token in row_list:
			if token.is_empty():
				continue
			if token.duration == TokenIcon.INFINITE:
				continue
			token.duration -= 1
			if token.duration == 0:
				token.expire()   # the expired-death event fires from here later


## Empties every board token (called between fights).
func _wipe_board() -> void:
	for row_list in [_dice_tokens(), _player_slot_token_list, _monster_token_list]:
		for token in row_list:
			token.expire()


## the dice row's tokens, read off the dice
func _dice_tokens() -> Array[Token]:
	var out : Array[Token] = []
	for die in _run_dice_list:
		out.append(die.current_token)
	return out


## the dice row's faces, as a copy (for the projection seam and preview trials)
func _face_values() -> Array:
	var out : Array = []
	for die in _run_dice_list:
		out.append(die.current_value)
	return out


# Conditional pool reads the board as the round starts (after last round's tokens, before this round's placements).
## Rebuilds every run die's faces from the held dice mods (GDD §4 stages); no-op without dice mods.
func _rebuild_dice_faces() -> void:
	var mod_list : Array = RunState.dice_mod_list()
	if mod_list.is_empty():
		return
	var board := GameEvent.new()
	_stamp_board(board)
	var condition_met := func(mod: DiceModEffect) -> bool:
		if mod.condition_enemy:
			return board.count_glyph(TokenWrite.Row.MONSTER, mod.condition_glyph) > 0
		return board.player_has(mod.condition_glyph) or (mod.condition_glyph_b != null and board.player_has(mod.condition_glyph_b))
	for die in _run_dice_list:
		die.face_list = DiceModEffect.build_faces(die.element, mod_list, condition_met, _pair_picks)
		if die.roll_type is RollTypeLucky:
			die.roll_type = die.roll_type.duplicate()   # never touch the authored resource
			die.roll_type.lucky_count = DiceModEffect.blue_lucky_count(mod_list)


## Floor-at-own-minimum: each column's die minimum (BASE, MULT, ANTI), plus 0 for the anti-type slot.
func _player_min_list() -> Array:
	var out : Array = []
	for die in _run_dice_list:
		out.append(die.face_list.min() if not die.face_list.is_empty() else 1)
	out.append(0)
	return out


## the dice row's elements, as a copy
func _elements() -> Array:
	var out : Array = []
	for die in _run_dice_list:
		out.append(die.element)
	return out


## gives an event the live dice plus the slot and monster token lists
func _stamp_board(event: GameEvent):
	event.dice_list = _run_dice_list
	event.player_slot_token_list = _player_slot_token_list
	event.monster_token_list = _monster_token_list


## Spawns the room's monster (voyage runs) or the gauntlet's next (legacy); data set before it enters the tree.
func _spawn_monster() -> void:
	_fight_round = 0
	_pair_picks = {}
	_monster = preload("res://character/monster/Monster.tscn").instantiate() as Monster
	if RunState.active and RunState.current_room and RunState.current_room.monster:
		_monster.data = RunState.current_room.monster
	else:
		_monster.data = Encounter.next_monster
	add_child(_monster)
	_monster.hp.hp_changed.connect(_on_monster_hp_changed)   # live ring drain during resolve
	_monster.revived.connect(_on_monster_revived)
	_push_monster_texture()   # show this monster's portrait in the scouter


# A wipe is not an overwrite, so no TOKEN_DEATH reactions fire (same as the fight-end wipe); the player's board is kept.
## Wipes the monster's tokens when it spends a life (GDD §6).
func _on_monster_revived() -> void:
	for token in _monster_token_list:
		token.expire()


## Shows the current monster's portrait on the scouter.
func _push_monster_texture() -> void:
	if _monster_texture and _monster and _monster.data:
		_monster_texture.texture = _monster.data.texture


## the F1 debug overlay: every active effect incl. the base kit (the Mods button shows only run boons)
var _mod_panel : ModReadoutPanel


## F1 toggles the debug readout of everything active this fight.
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_F1:
		if _mod_panel == null:
			_mod_panel = ModReadoutPanel.new()
			add_child(_mod_panel)
			_mod_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP, Control.PRESET_MODE_MINSIZE, 40)
		_mod_panel.toggle(_mod_readout())
		if _mod_panel.visible:
			RunLog.record_mods_view("combat", "f1", RunState.rooms_advanced, _fx.effect_list.size())   # f1 counts every registered effect, base kit included


## One line per registered effect: id, tier, duration, bench state, live state.
func _mod_readout() -> String:
	var lines : Array[String] = ["[b]active this fight[/b] (debug)"]
	for e in _fx.effect_list:
		var line : String = "%s  t%d" % [e.id, e.tier]
		if e.duration > 0:
			line += "  (%d rounds left)" % e.duration
		var state : String = e.state_readout()
		if state != "":
			line += "  [%s]" % state
		if not e.active:
			line = "[color=#777777]%s  — benched, higher tier held[/color]" % line
		lines.append(line)
	return "\n".join(lines)


## Grants every modifier .tres flagged base_mod (the always-on kit; replaces the hand-kept base_mods array).
func _grant_base_mods() -> void:
	_scan_base_mods("res://combat/effects/modifier")


## Recursively loads a folder's .tres and grants the base_mod-flagged Effects.
func _scan_base_mods(path: String) -> void:
	for dir in DirAccess.get_directories_at(path):
		_scan_base_mods(path + "/" + dir)
	for file in DirAccess.get_files_at(path):
		file = file.trim_suffix(".remap")   # exported builds list remapped resource names
		if not file.ends_with(".tres"):
			continue
		var res = load(path + "/" + file)
		if res is Effect and res.base_mod:
			_fx.add(res)


## Duplicates the player's authored dice into this run's live copies.
func _build_run_dice() -> void:
	_run_dice_list.clear()
	if player_data == null:
		push_error("CombatRework: player_data unassigned — no run dice built")
		return
	for dice in player_data.dice_list:
		_run_dice_list.append(dice.make_run_copy())


## Spawns the lean player entity (HP + state only); voyage runs carry HP in from RunState.
func _spawn_player() -> void:
	_player = preload("res://character/Player.tscn").instantiate() as PlayerCharacter
	add_child(_player)
	if RunState.active:
		_player.hp.max_hp = RunState.player_max_hp()   # stat mods included
		_player.hp.current_hp = RunState.player_hp
	_player.hp.hp_changed.connect(_on_player_hp_changed)   # live ring drain during resolve


# On a back CanvasLayer (layer -1 → renders behind the whole UI).
## Spawns the background starfield.
func _spawn_starfield() -> void:
	var bg : CanvasLayer = CanvasLayer.new()
	bg.layer = -1
	add_child(bg)
	bg.add_child(Starfield.new())


# Already deferred out of the FSM transition by the call_deferred, so no extra wait needed.
## On WIN: voyage runs report and return to the frontier (boss = floor cleared); legacy gauntlet advances in place.
func _on_victory() -> void:
	if RunState.active:
		RunState.player_hp = _player.hp.current_hp
		RunState.report_clear()
		if RunState.current_room.type == RoomResource.Type.BOSS:
			RunLog.end_run("cleared")
			RunState.end_run()
			get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")
		else:
			get_tree().change_scene_to_file("res://voyage/voyage.tscn")
		return
	if Encounter.current_monster_order >= Encounter.monster_list.size() - 1:
		RunLog.end_run("cleared")   # last monster down — run logged
		return
	Encounter.current_monster_order += 1
	_respawn_monster()
	_wipe_board()
	CombatState.start()


# Deferred + delayed so the defeat screen is seen before the scene changes.
## Returns to the main menu after a defeat.
func _return_to_menu() -> void:
	await get_tree().create_timer(2.0).timeout
	get_tree().change_scene_to_file("res://ui/main_menu/main_menu.tscn")


## Swaps the dead monster for the next gauntlet entry.
func _respawn_monster() -> void:
	if is_instance_valid(_monster):
		_monster.queue_free()
	_spawn_monster()
	_sync_rings_exact()   # show the new monster at full immediately (no 0-flash before planning)
	_log_begin_fight()    # open the next fight's log record (player + HP persist)


## Current round's projected monster roll [base, mult, anti, anti_type].
func _monster_pattern() -> Array:
	return _project_monster().to_pattern()


# Fallback (no monster yet) reads the last published numbers; its colours are a placeholder.
## The monster's numbers right now: live dice + lasting colour bonuses, then its interpreters (dry, previews included).
func _project_monster() -> MonsterProjectEvent:
	var ev := MonsterProjectEvent.new()
	ev.trigger = Effect.Trigger.MONSTER_PROJECT
	if not is_instance_valid(_monster) or not _monster.round_pattern:
		var p : Array = CurrentRoll.current_monster_pattern
		ev.value_list.assign([p[0], p[1], p[2]])
		ev.color_list = Pattern.SLOT_COLOR_LIST.duplicate()
		return ev
	ev.value_list.assign(_monster.live_value_list)
	ev.color_list = _monster.live_color_list.duplicate()
	for i in ev.value_list.size():
		ev.value_list[i] += _monster.color_bonus.get(ev.color_list[i], 0)
	_stamp_board(ev)
	_monster.fx.dispatch(ev)
	_fx.dispatch(ev)   # the player's tokens on the monster's chips (Anti mark) change its numbers too
	for i in ev.value_list.size():
		if ev.chip_cut[i] > 0:
			ev.value_list[i] = maxi(ev.value_list[i] - ev.chip_cut[i], mini(1, ev.value_list[i]))   # Anti mark floors at the chip's minimum (1)
	return ev


# Shield walls read the dice as they stand (a pending swap's face is not folded in).
## The board's damage modifiers for the resolver, plus the monster's base armor / evasion after pierce / accuracy.
func _ledger_mods() -> Dictionary:
	var ev := LedgerEvent.new()
	ev.trigger = Effect.Trigger.LEDGER
	_stamp_board(ev)
	_fx.dispatch(ev)
	if is_instance_valid(_monster) and _monster.data:
		var bonus : Vector2i = RunState.floor_monster_bonus()
		ev.armor = maxi(_monster.data.base_armor + bonus.x - RunState.stat_total(StatEffect.Kind.PIERCE), 0)
		ev.evasion = maxi(_monster.data.base_evasion + bonus.y - RunState.stat_total(StatEffect.Kind.ACCURACY), 0)
	return ev.to_dictionary()


## Publishes the projected monster roll + extra hits for the FSM to resolve (planning entry + commit; the only writer).
func _publish_monster_pattern() -> void:
	var projected : MonsterProjectEvent = _project_monster()
	CurrentRoll.current_monster_pattern = projected.to_pattern()
	CurrentRoll.current_monster_extra_list = projected.extra_hit_list.duplicate()



## Resolves the staged outcome into a min/max range dictionary.
func _resolve() -> Dictionary:
	var slot : int = _pending_slot()
	# The gamble fold: the pending die's own possible faces, not an assumed 1..6 (deterministic roll types collapse to exact).
	var trials : Array = _run_dice_list[slot].possible_face_list(_run_dice_list[slot].current_value) if slot != -1 else [-1]
	var projected : MonsterProjectEvent = _project_monster()
	var monster_pattern : Array = projected.to_pattern()
	var mods : Dictionary = _ledger_mods()
	# Commit payouts are previewed once on the dice as they stand (a Volatility pop off a rerolling Blue is not folded in).
	var commit_event : CommitEvent = _preview_commit()
	var commit_ignite : int = commit_event.ignite_tick_list.reduce(func(sum, amount): return sum + amount, 0)
	var commit_resonance : int = commit_event.detonation_list.reduce(func(sum, amount): return sum + amount, 0)
	var deal : Array[int] = []
	var take : Array[int] = []
	var per_hit : Array[int] = []
	var hits : Array[int] = []
	var m_per_hit : Array[int] = []
	var m_hits : Array[int] = []
	var m_shield : Array[int] = []
	var deal_vuln : Array[int] = []
	var deal_puncture : Array[int] = []
	var deal_payback : Array[int] = []
	var raw_base : Array[int] = []
	var raw_mult : Array[int] = []
	for v in trials:
		var vals : Array = _face_values()
		if slot != -1:
			vals[slot] = v
		var pattern : Array = _project(vals, _elements())   # projection seam: previews see roll-modifying effects
		var o : Dictionary = CurrentRoll.compute_outcome(pattern, monster_pattern, projected.extra_hit_list, _player_min_list(), mods)
		deal.append(o.player.total)
		take.append(o.monster.total)
		per_hit.append(o.player.per_hit)
		hits.append(o.player.hits)
		m_per_hit.append(o.monster.per_hit)
		m_hits.append(o.monster.hits)
		m_shield.append(o.monster.shielded)
		deal_vuln.append(o.player.vuln_bonus)
		deal_puncture.append(o.player.puncture_bonus)
		deal_payback.append(o.player.payback)
		raw_base.append(pattern[0])
		raw_mult.append(pattern[1])
	return {
		"deal": [deal.min(), deal.max()],
		"take": [take.min(), take.max()],
		"per_hit": [per_hit.min(), per_hit.max()],
		"hits": [hits.min(), hits.max()],
		"m_per_hit": [m_per_hit.min(), m_per_hit.max()],
		"m_hits": [m_hits.min(), m_hits.max()],
		"raw_base": [raw_base.min(), raw_base.max()],
		"raw_mult": [raw_mult.min(), raw_mult.max()],
		"m_extra": projected.extra_hit_list.duplicate(),
		"m_shield": [m_shield.min(), m_shield.max()],
		"deal_vuln": [deal_vuln.min(), deal_vuln.max()],
		"deal_puncture": [deal_puncture.min(), deal_puncture.max()],
		"deal_payback": [deal_payback.min(), deal_payback.max()],
		"commit_ignite": commit_ignite,
		"commit_resonance": commit_resonance,
		"commit_other": commit_event.monster_damage - commit_ignite - commit_resonance,
	}


## Index of the pending (gamble) slot, or -1.
func _pending_slot() -> int:
	for i in _pending.size():
		if _pending[i]:
			return i
	return -1


## Clears the pending marks.
func _reset_pending() -> void:
	_pending = [false, false, false]


## "5" when lo == hi, else "5~8".
func _range_str(lo: int, hi: int) -> String:
	return str(lo) if lo == hi else "%d~%d" % [lo, hi]


## Saves the current dice arrangement as the round-start hand for Cancel.
func _snapshot() -> void:
	_snapshot_dice_list = _run_dice_list.duplicate()   # refs only — moves rearrange dice, never mutate them mid-planning

## Opens a run-log fight record for the current monster.
func _log_begin_fight() -> void:
	if _monster and _monster.hp and _player and _player.hp:
		RunLog.begin_fight(_monster.monster_name, _monster.hp.max_hp, _player.hp.current_hp)


## Current dice as [[value, element_name], ...] for the run log.
func _dice_snapshot() -> Array:
	var out : Array = []
	for die in _run_dice_list:
		out.append([die.current_value, _element_name(die.element)])
	return out


## Element enum value → its name string.
func _element_name(element: Rollables.Element) -> String:
	match element:
		Rollables.Element.RED: return "RED"
		Rollables.Element.GREEN: return "GREEN"
		Rollables.Element.BLUE: return "BLUE"
		Rollables.Element.WHITE: return "WHITE"
		_: return "?"


## Swaps two entries of an array in place.
func _swap(arr: Array, i: int, j: int) -> void:
	var t = arr[i]; arr[i] = arr[j]; arr[j] = t


## Cycles an array k steps right in place.
func _shift_right(arr: Array, k: int) -> void:
	for _i in k:
		arr.push_front(arr.pop_back())

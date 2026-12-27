##The record of the current run
extends Node

# Run history logger (autoload "RunLog").
# The rework controller reports run / fight / round events; end_run() appends one JSON line per completed run to user://run_log.jsonl for later analysis (real play vs balance_sim).
# Local-only, no upload.
# Abandoned runs are flushed with outcome "abandoned" when the window closes (see _notification).

const PATH = "user://run_log.jsonl"

var _run : Dictionary = {}
## raw damage that landed before the next round opened (round-start ticks); begin_round takes it
var _pending_damage : Dictionary = {}


# Where players quit IS balance data; outcome stays "abandoned".
# Desktop only; a mobile export should also flush on NOTIFICATION_APPLICATION_PAUSED (revisit at export time).
## Flushes the in-progress run when the window closes.
func _notification(what: int) -> void:
	if what == NOTIFICATION_WM_CLOSE_REQUEST and not _run.is_empty():
		_run["final_hp"] = _final_hp()
		_append(JSON.stringify(_run))
		_run = {}


# relics = active relic names, so analysis can segment runs by grant (empty = vanilla).
## Starts a fresh run record (discards any unfinished one).
func begin_run(start_hp: int, relic_list: Array = [], run_seed: int = -1) -> void:
	_pending_damage = {}
	_run = {
		"ts": Time.get_datetime_string_from_system(),
		"seed": run_seed,   # RunState.start_run(floor, seed) replays the run (owner 12-21)
		"start_hp": start_hp,
		"relics": relic_list,
		"outcome": "abandoned",   # overwritten by end_run
		"died_to": null,
		"final_hp": start_hp,
		"fights": [],
	}


## Appends one route entry (room picks, leaks, payouts) to the open run.
func record_route(entry: Dictionary) -> void:
	if _run.is_empty():
		return
	if not _run.has("route"):
		_run["route"] = []
	_run["route"].append(entry)


# In combat, fight/round index the open fight and round; on the voyage they are null.
## Appends one mods-panel opening to the run (where, how, and how many mods were held).
func record_mods_view(screen: String, via: String, room: int, mod_count: int) -> void:
	if _run.is_empty():
		return
	if not _run.has("mods_views"):
		_run["mods_views"] = []
	var in_combat : bool = screen == "combat" and not _run["fights"].is_empty()
	var f = _current_fight()
	_run["mods_views"].append({
		"screen": screen, "via": via, "room": room, "mods": mod_count,
		"fight": _run["fights"].size() - 1 if in_combat else null,
		"round": f["rounds"].size() - 1 if in_combat and not f["rounds"].is_empty() else null,
	})


## Opens a fight record (player HP carries in from the previous fight).
func begin_fight(monster: String, max_hp: int, hp_in: int) -> void:
	if _run.is_empty():
		return
	_run["fights"].append({
		"monster": monster, "max_hp": max_hp, "hp_in": hp_in,
		"hp_out": null, "rounds": [],
	})


# Defaults let a round stand even if it never resolves.
## Opens a round with its start-of-round state (dice, monster roll, HP both sides).
func begin_round(start_dice: Array, monster_pattern: Array, hp_player: int, hp_monster: int) -> void:
	var f = _current_fight()
	if f == null:
		return
	f["rounds"].append({
		"start": start_dice,
		"monster_roll": monster_pattern,
		"hp_before": {"player": hp_player, "monster": hp_monster},
		"action": {"type": "pass"},
		"after": start_dice.duplicate(true),
		"deal": 0, "take": 0,
		"hp_after": {"player": hp_player, "monster": hp_monster},
	})
	if not _pending_damage.is_empty():
		f["rounds"].back()["damage"] = _pending_damage
		_pending_damage = {}


## Stores the floor-at-own-minimum list the round resolves with (each player column's die minimum).
func record_player_min(min_list: Array) -> void:
	var r = _current_round()
	if r != null:
		r["player_min"] = min_list


## Stores the board's damage modifiers the round resolves with (shield, Vuln, Puncture, exposure, armor / evasion).
func record_ledger_mods(mods: Dictionary) -> void:
	var r = _current_round()
	if r != null:
		r["ledger_mods"] = mods


## Overwrites the open round's monster roll with what resolves (commit-time projection) + its extra hits.
func record_monster_roll(monster_pattern: Array, extra_hit_list: Array) -> void:
	var r = _current_round()
	if r == null:
		return
	r["monster_roll"] = monster_pattern
	if not extra_hit_list.is_empty():
		r["monster_extra"] = extra_hit_list


# Entry shape: {trigger, acted:[{relic,trigger}], optional delta_*_hp / rerolled / denied}.
## Appends one effect-system event entry to the open round.
func record_event(entry: Dictionary) -> void:
	var r = _current_round()
	if r == null:
		return
	if not r.has("events"):
		r["events"] = []
	r["events"].append(entry)


# Replaces the retired on-screen debug readout (it overflowed the status row); analysis reads it from the JSON instead.
## Records each active effect's live state ({id: state}) on the open round; empty states are skipped.
func record_state(state: Dictionary) -> void:
	var r = _current_round()
	if r == null or state.is_empty():
		return
	r["fx_state"] = state


## Marks the open round as having spent a monster life (HP refilled to max mid-round).
func record_revive() -> void:
	var r = _current_round()
	if r == null:
		return
	r["revive"] = true


## Records the player's move + post-move dice for the open round.
func record_action(action: Dictionary, after_dice: Array) -> void:
	var r = _current_round()
	if r == null:
		return
	r["action"] = action
	r["after"] = after_dice


# deal/take are the actual HP deltas, so a kill-skip reads take 0 and over-kill is clamped.
## Finalizes the open round from post-resolve HP.
func record_result(hp_player: int, hp_monster: int) -> void:
	var r = _current_round()
	if r == null:
		return
	var pa : int = max(hp_player, 0)
	var ma : int = max(hp_monster, 0)
	r["hp_after"] = {"player": pa, "monster": ma}
	r["deal"] = max(r["hp_before"]["monster"] - ma, 0)
	r["take"] = max(r["hp_before"]["player"] - pa, 0)


# deal / take are HP deltas (clamped, blind to overkill, revive refills and round-start ticks); this tally is the raw amount per source.
# Shape: "damage": {"monster": {"hits": 12, "commit": 16, "total": 28}, "player": {...}}.
## Adds raw damage to a round's tally; next_round = it landed before that round opened.
func record_damage(target: String, source: String, amount: int, next_round: bool = false) -> void:
	if amount <= 0:
		return
	var tally : Dictionary = _pending_damage
	if not next_round:
		var r = _current_round()
		if r == null:
			return
		tally = r.get_or_add("damage", {})
	var side : Dictionary = tally.get_or_add(target, {"total": 0})
	side[source] = side.get(source, 0) + amount
	side["total"] += amount


## Closes the open fight.
func end_fight(hp_out: int) -> void:
	var f = _current_fight()
	if f == null:
		return
	f["hp_out"] = hp_out


## Finalizes the run and appends it as one JSON line.
func end_run(outcome: String, died_to = null) -> void:
	if _run.is_empty():
		return
	_run["outcome"] = outcome
	_run["died_to"] = died_to
	_run["final_hp"] = _final_hp()
	_append(JSON.stringify(_run))
	_run = {}


## The open fight record, or null.
func _current_fight():
	if _run.is_empty() or _run["fights"].is_empty():
		return null
	return _run["fights"].back()


## The open round record, or null.
func _current_round():
	var f = _current_fight()
	if f == null or f["rounds"].is_empty():
		return null
	return f["rounds"].back()


## The player's latest logged HP.
func _final_hp() -> int:
	var f = _current_fight()
	if f != null and not f["rounds"].is_empty():
		return f["rounds"].back()["hp_after"]["player"]
	return _run.get("start_hp", 0)


## Appends one line to the log file, seeking to end so runs accumulate.
func _append(line: String) -> void:
	var f : FileAccess
	if FileAccess.file_exists(PATH):
		f = FileAccess.open(PATH, FileAccess.READ_WRITE)
		if f:
			f.seek_end()
	else:
		f = FileAccess.open(PATH, FileAccess.WRITE)
	if f == null:
		push_warning("RunLog: could not open %s" % PATH)
		return
	f.store_line(line)
	f.close()
	print("json saved")

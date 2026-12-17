extends Node
# The run's owner (autoload "RunState"): pool, leak, rooms, grants, player HP.
# Scenes are room-scoped and disposable; anything that must survive a scene change lives here.

## the sheet the run plays with
var player_data : PlayerResource = preload("res://character/player_character/player_default.tres")

var active : bool = false
var floor_data : FloorResource
## the information pool: threshold score, decay clock, and wallet in one number
var pool : int = 0
## the NEXT advance's cost, rolled ahead so the frontier can preview it
var next_leak : int = 0
## the minimum info needed, accumulated from per-room dice rises
var floor_value : int = 0
## the NEXT advance's floor rise, rolled ahead so the frontier can preview it
var next_floor_rise : int = 0
var rooms_advanced : int = 0
var player_hp : int = 20
var current_room : RoomResource
## this run's rolled boss (the mark) — one identity per contract, revealed at threshold
var boss_room : RoomResource
## mods granted during the run ({effect, tier}); each combat re-grants them into its EffectHost
var granted_list : Array = []
## true when a cleared fight's boon offer is owed on the next frontier
var pending_boon : bool = false


## Opens a fresh run on a floor.
func start_run(floor_resource: FloorResource) -> void:
	active = true
	floor_data = floor_resource
	pool = floor_data.dossier
	floor_value = 0
	rooms_advanced = 0
	granted_list = []
	player_hp = player_max_hp()
	current_room = null
	boss_room = floor_data.boss_pool.pick_random() if not floor_data.boss_pool.is_empty() else null
	_roll_leak()
	_roll_floor_rise()
	RunLog.begin_run(player_hp, [])


# Fight cards are duplicated so each DRAW advertises its own random boon tree (monsters are not tree-bound).
# No room shows twice on one frontier (owner 12-17); a floor with fewer than 3 rooms repeats rather than show an empty card.
## The three frontier offers, all different rooms; the boss card forces in at threshold.
func draw_frontier() -> Array[RoomResource]:
	var out : Array[RoomResource] = []
	if boss_found() and boss_room:
		out.append(boss_room)
	var draw_list : Array[RoomResource] = []
	while out.size() < 3:
		if draw_list.is_empty():
			draw_list = fight_pool() + floor_data.rest_pool
			draw_list.shuffle()
		var room : RoomResource = draw_list.pop_back()
		if room.type in [RoomResource.Type.MONSTER, RoomResource.Type.ELITE] and not floor_data.family_glyph_list.is_empty():
			room = room.duplicate()
			room.boon_glyph = floor_data.family_glyph_list.pick_random()
		out.append(room)
	return out


## The fight rooms this frontier draws from: easy until hard_after rooms have passed, then hard (easy if hard is empty).
func fight_pool() -> Array[RoomResource]:
	if rooms_advanced >= floor_data.hard_after and not floor_data.hard_pool.is_empty():
		return floor_data.hard_pool
	return floor_data.easy_pool


## True when the pool has found the boss.
func boss_found() -> bool:
	return pool >= floor_data.threshold


## Commits to a room: pays the previewed leak and the previewed floor rise, sets the room.
func advance(room: RoomResource) -> void:
	var leak_paid : int = next_leak
	_pay_tick()
	current_room = room
	RunLog.record_route({"room": room.room_name, "type": RoomResource.Type.keys()[room.type],
		"leak_paid": leak_paid, "pool": pool, "floor": floor_value})


## Passes the frontier: pays a full tick (leak + floor rise) and earns nothing.
func pass_frontier() -> void:
	_pay_tick()
	current_room = null
	RunLog.record_route({"room": "pass", "pool": pool, "floor": floor_value})


## One frontier tick: the previewed leak drains the pool, the previewed rise lifts the floor, both reroll.
func _pay_tick() -> void:
	pool = maxi(pool - next_leak, 0)
	floor_value += next_floor_rise
	rooms_advanced += 1
	_roll_leak()
	_roll_floor_rise()


## The minimum info needed to stay on the trail.
func pursuit_floor() -> int:
	return floor_value


# World constant, unmoddable: the rise dice grow with depth — room 1 rises 1d2, room 2 1d4, room 3 1d6...
## Rolls the next floor rise on the depth's dice.
func _roll_floor_rise() -> void:
	next_floor_rise = randi_range(1, 2 * (rooms_advanced + 1))


## True when the pool has fallen below the pursuit floor — the trail has gone cold.
func trail_cold() -> bool:
	return pool < pursuit_floor()


## Adds a cleared room's payout to the pool; fights owe a boon offer.
func report_clear() -> void:
	if current_room:
		pool += floori(current_room.payout() * (100 + stat_total(StatEffect.Kind.CONNECTION)) / 100.0)   # Connection gained up, rounded down
		if current_room.type in [RoomResource.Type.MONSTER, RoomResource.Type.ELITE]:
			pending_boon = true
		RunLog.record_route({"cleared": current_room.room_name,
			"payout": current_room.payout(), "pool": pool})


# Tiers (GDD §7.5): held tier + 1, capped per boon (3; binary suffixes 1; generators 2 until t3 exists); stacking stats repeat at t1.
# A cleared fight room's family glyph limits the offer to that family (owner 12-17); a room without one draws from the full catalog.
## Up to three boon offers ({effect, tier}); logs the offer (and the family) to the run's route.
func draw_boons() -> Array:
	var family : Glyph = current_room.boon_glyph if current_room else null
	if family:
		var family_out : Array = BoonCatalog.family_offer(family, held_entry)
		if not family_out.is_empty():
			RunLog.record_route({"offer": family_out.map(func(o): return _log_entry(o.effect, o.tier)), "family": family.id})
		return family_out
	var eligible : Array = BoonCatalog.eligible(held_entry)
	eligible.shuffle()
	var out : Array = []
	var seen : Dictionary = {}
	for offer in eligible:
		if seen.has(offer.effect.id):
			continue
		seen[offer.effect.id] = true
		out.append(offer)
		if out.size() == 3:
			break
	if not out.is_empty():
		RunLog.record_route({"offer": out.map(func(o): return _log_entry(o.effect, o.tier))})   # the cards shown, in screen order
	return out


## the highest tier a boon can reach (ruled 10-22)
const TIER_CAP : int = 3


## The held {effect, tier} entry for a boon id, or null.
func held_entry(id: String):
	for grant_entry in granted_list:
		if grant_entry.effect.id == id:
			return grant_entry
	return null


## The tier this run holds a boon at (0 = not held).
func held_tier(id: String) -> int:
	var entry = held_entry(id)
	return entry.tier if entry else 0


# Stacking stats append a new entry per pick; everything else replaces the held entry at its new tier.
## Grants a boon for the rest of the run; max-HP gains raise current HP by the same amount.
func grant(effect: Effect, tier: int) -> void:
	var max_before : int = player_max_hp()
	var stacks : bool = effect is StatEffect and (effect as StatEffect).stacks()
	if not stacks:
		var old = held_entry(effect.id)
		if old:
			granted_list.erase(old)
	effect.tier = tier
	granted_list.append({"effect": effect, "tier": tier})
	player_hp += maxi(player_max_hp() - max_before, 0)
	var entry : Dictionary = _log_entry(effect, tier)
	entry["boon"] = entry["id"]
	entry.erase("id")
	RunLog.record_route(entry)


## A boon's log form: id and tier, plus the upgrade path for a two-axis dice mod ("AB").
func _log_entry(effect: Effect, tier: int) -> Dictionary:
	var entry : Dictionary = {"id": effect.id, "tier": tier}
	if effect is DiceModEffect and not (effect as DiceModEffect).path_list.is_empty():
		entry["path"] = "".join((effect as DiceModEffect).path_list)
	return entry


## The run's total of a stat: stacking kinds sum every pick, percent kinds take the highest held.
func stat_total(kind: StatEffect.Kind) -> int:
	var total : int = 0
	for grant_entry in granted_list:
		var s : StatEffect = grant_entry.effect as StatEffect
		if s == null or s.kind != kind:
			continue
		total = total + s.amount() if s.stacks() else maxi(total, s.amount())
	return total


## Max integrity after the flat and percent stat mods.
func player_max_hp() -> int:
	var flat : int = player_data.max_hp + stat_total(StatEffect.Kind.MAX_HP_FLAT)
	return floori(flat * (100 + stat_total(StatEffect.Kind.MAX_HP_PERCENT)) / 100.0)


## This floor's addition to every monster's base armor (x) and base evasion (y).
func floor_monster_bonus() -> Vector2i:
	return Vector2i(floor_data.monster_armor_bonus, floor_data.monster_evasion_bonus) if floor_data else Vector2i.ZERO


## The held dice mods (DiceModEffect), for the controller's face rebuild.
func dice_mod_list() -> Array:
	var out : Array = []
	for grant_entry in granted_list:
		if grant_entry.effect is DiceModEffect:
			out.append(grant_entry.effect)
	return out


## Closes the run.
func end_run() -> void:
	active = false
	current_room = null


# Flat by law (tax the bar, not the wallet) — the rising pursuit floor is the governor, the leak is texture.
## Rolls the next advance's previewed leak.
func _roll_leak() -> void:
	next_leak = floor_data.leak_base + randi_range(0, floor_data.leak_spread)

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
	player_hp = player_data.max_hp
	current_room = null
	boss_room = floor_data.boss_pool.pick_random() if not floor_data.boss_pool.is_empty() else null
	granted_list = []
	_roll_leak()
	_roll_floor_rise()
	RunLog.begin_run(player_hp, [])


# Fight cards are duplicated so each DRAW advertises its own random boon tree (monsters are not tree-bound).
## The three frontier offers; the boss card forces in at threshold.
func draw_frontier() -> Array[RoomResource]:
	var out : Array[RoomResource] = []
	if boss_found() and boss_room:
		out.append(boss_room)
	while out.size() < 3:
		var room : RoomResource = floor_data.room_pool.pick_random()
		if room.type in [RoomResource.Type.MONSTER, RoomResource.Type.ELITE] and not floor_data.family_glyph_list.is_empty():
			room = room.duplicate()
			room.boon_glyph = floor_data.family_glyph_list.pick_random()
		out.append(room)
	return out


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
		pool += current_room.info_payout
		if current_room.type in [RoomResource.Type.MONSTER, RoomResource.Type.ELITE]:
			pending_boon = true
		RunLog.record_route({"cleared": current_room.room_name,
			"payout": current_room.info_payout, "pool": pool})


# Appliers/placers roll their offered tier (rare-high); interpreters keep the authored tier (tier is meaningless on them).
## Three distinct boon offers ({effect, tier}) drawn from the floor's pool.
func draw_boons() -> Array:
	var pool_copy : Array[Effect] = floor_data.boon_pool.duplicate()
	pool_copy.shuffle()
	var out : Array = []
	for effect in pool_copy.slice(0, 3):
		var tier : int = effect.tier
		if effect is TokenApplier or effect is TokenPlacer:
			tier = _roll_tier()
		out.append({"effect": effect, "tier": tier})
	return out


## the draw weights for tiers t1..t4 — higher is rarer
const TIER_WEIGHT : Array[int] = [8, 4, 2, 1]


## Rolls an offer's tier from the weight table.
func _roll_tier() -> int:
	var total : int = 0
	for w in TIER_WEIGHT:
		total += w
	var pick : int = randi_range(1, total)
	for t in TIER_WEIGHT.size():
		pick -= TIER_WEIGHT[t]
		if pick <= 0:
			return t + 1
	return 1


## Grants a boon at its drawn tier for the rest of the run.
func grant(effect: Effect, tier: int) -> void:
	granted_list.append({"effect": effect, "tier": tier})
	RunLog.record_route({"boon": effect.id, "tier": tier})


## Closes the run.
func end_run() -> void:
	active = false
	current_room = null


# Flat by law (tax the bar, not the wallet) — the rising pursuit floor is the governor, the leak is texture.
## Rolls the next advance's previewed leak.
func _roll_leak() -> void:
	next_leak = floor_data.leak_base + randi_range(0, floor_data.leak_spread)

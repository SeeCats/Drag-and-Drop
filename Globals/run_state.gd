extends Node
# The run's owner (autoload "RunState"): pool, leak, rooms, grants, player HP.
# Scenes are room-scoped and disposable; anything that must survive a scene change lives here.

## the sheet the run plays with
var player_data : PlayerResource = preload("res://character/player_character/player_default.tres")
## the hunter's save: owned and worn gear (owner 12-31); dice and max HP always come from player_default.tres
const SAVE_PATH := "user://player.tres"
## the passive none (owner 12-31); loaded by path, so it works before the editor registers the class name
const NONE_EFFECT := preload("res://combat/effects/none_effect.gd")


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
## the boss on the current frontier; rerolled on every frontier draw once the threshold is reached (owner 12-21)
var boss_room : RoomResource
# Owner 12-21: every gameplay random draw follows the run seed; cosmetics (starfield, damage-number spots) stay on the global random.
## this run's seed; start_run picks one unless given one (a logged seed replays the run)
var run_seed : int = randi()
## the current fight's round, set by the combat controller; part of every keyed draw's key
var combat_round : int = 0
## the per-system streams, created on first use from run_seed
var _stream_dict : Dictionary = {}
## mods granted during the run ({effect, tier}); each combat re-grants them into its EffectHost
var granted_list : Array = []
## true when a cleared fight's boon offer is owed on the next frontier
var pending_boon : bool = false


## Opens a fresh run on a floor; seed_value -1 rolls a fresh seed.
func start_run(floor_resource: FloorResource, seed_value: int = -1) -> void:
	run_seed = seed_value if seed_value != -1 else randi()
	_stream_dict = {}
	combat_round = 0
	active = true
	floor_data = floor_resource
	pool = floor_data.dossier
	floor_value = 0
	rooms_advanced = 0
	granted_list = []
	player_hp = player_max_hp()
	current_room = null
	boss_room = pick_from(floor_data.boss_pool, stream("frontier")) if not floor_data.boss_pool.is_empty() else null
	_roll_leak()
	_roll_floor_rise()
	RunLog.begin_run(player_hp, [], run_seed)
	_grant_gear()


## Loads the hunter's gear at launch.
func _ready() -> void:
	load_player()


# Only the gear is read from the save, so dice and max HP tuned in player_default.tres always apply.
# The first launch (no save, or an empty stash) gets the test stash once (owner 12-31, until extraction makes gear).
## Reads owned and worn gear from the save file.
func load_player() -> void:
	if FileAccess.file_exists(SAVE_PATH):
		var saved := ResourceLoader.load(SAVE_PATH, "", ResourceLoader.CACHE_MODE_IGNORE) as PlayerResource
		if saved:
			player_data.gear_stash = saved.gear_stash
			player_data.gear_list.assign(saved.gear_list.filter(func(g): return g in saved.gear_stash))
			for gear in player_data.gear_stash:
				gear.resolve()   # owner 12-31: pieces point into the catalog, so a catalog change reaches them here
	if player_data.gear_stash.is_empty():
		for gear in test_gear_stash():
			player_data.gear_stash.append(gear)
		save_player()


# The dice save as references to their res:// files; gear pieces and their mods save inside the file.
## Writes the hunter's sheet to the save file.
func save_player() -> void:
	var error : int = ResourceSaver.save(player_data, SAVE_PATH)
	if error != OK:
		push_error("RunState: could not save %s (error %d)" % [SAVE_PATH, error])


## Adds a gear piece to the hunter's stash and saves (extraction will call this).
func add_gear(gear: Gear) -> void:
	if gear in player_data.gear_stash:
		return
	player_data.gear_stash.append(gear)
	save_player()


# resolve() builds fresh mods, so a worn piece's effects carry no state from an earlier run.
## Grants every worn gear piece's prefix and suffix at tier 1.
func _grant_gear() -> void:
	for gear in player_data.gear_list:
		gear.resolve()
		for pair in [[gear.prefix, gear.prefix_tier], [gear.suffix, gear.suffix_tier]]:
			if pair[0] and not pair[0] is NONE_EFFECT:   # none grants nothing
				grant(pair[0], pair[1], true)
	player_hp = player_max_hp()


# A fixed seed keeps the set the same between launches; it is drawn on its own rng, so it never moves the run's streams.
## The test stash (owner 12-31, until extraction makes gear; seeds an empty save once): each piece is one family's generator and one of that family's suffixes.
func test_gear_stash(count: int = 8) -> Array[Gear]:
	var rng := RandomNumberGenerator.new()
	rng.seed = 20261231
	var out : Array[Gear] = []
	var family_list : Array = BoonCatalog.ENEMY_FAMILIES + BoonCatalog.PLAYER_FAMILIES
	for i in count:
		var family : String = family_list[i % family_list.size()]
		var gear := Gear.new()
		gear.prefix_id = BoonCatalog._random_generator(family, [], null, false, rng).id
		var suffix_id_list : Array[String] = BoonCatalog.family_suffix_id_list(family)
		gear.suffix_id = RunState.pick_from(suffix_id_list, rng) if not suffix_id_list.is_empty() else ""
		gear.gear_name = "test_gear_%d" % i
		gear.resolve()
		out.append(gear)
	return out


# Fight cards are duplicated so each DRAW advertises its own random boon tree (monsters are not tree-bound).
# No room shows twice on one frontier (owner 12-17); a floor with fewer than 3 rooms repeats rather than show an empty card.
# Owner 12-21: the boss rerolls on every room step, so a build weak to one boss can pass and meet another (repeats allowed).
## The three frontier offers, all different rooms; the boss card forces in at threshold.
func draw_frontier() -> Array[RoomResource]:
	var out : Array[RoomResource] = []
	if boss_found() and not floor_data.boss_pool.is_empty():
		boss_room = pick_from(floor_data.boss_pool, stream("frontier"))
		out.append(boss_room)
	var draw_list : Array[RoomResource] = []
	while out.size() < 3:
		if draw_list.is_empty():
			draw_list = fight_pool() + floor_data.rest_pool
			shuffle_with(draw_list, stream("frontier"))
		var room : RoomResource = draw_list.pop_back()
		if room.type in [RoomResource.Type.MONSTER, RoomResource.Type.ELITE] and not floor_data.family_glyph_list.is_empty():
			room = room.duplicate()
			room.boon_glyph = pick_from(floor_data.family_glyph_list, stream("frontier"))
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
	next_floor_rise = stream("economy").randi_range(1, 2 * (rooms_advanced + 1))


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
	shuffle_with(eligible, stream("offer"))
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
# A generator replaces the held generator of the same token, whatever its trigger (the id contains the trigger).
## Grants a boon for the rest of the run; max-HP gains raise current HP by the same amount.
func grant(effect: Effect, tier: int, from_gear: bool = false) -> void:
	var max_before : int = player_max_hp()
	var stacks : bool = effect is StatEffect and (effect as StatEffect).stacks()
	if not stacks:
		var old = held_entry(effect.id)
		if effect is GeneratorEffect:
			for grant_entry in granted_list:
				if grant_entry.effect is GeneratorEffect and grant_entry.effect.glyph.id == effect.glyph.id:
					old = grant_entry
		if old:
			granted_list.erase(old)
	effect.tier = tier
	granted_list.append({"effect": effect, "tier": tier})
	player_hp += maxi(player_max_hp() - max_before, 0)
	var entry : Dictionary = _log_entry(effect, tier)
	entry["boon"] = entry["id"]
	entry.erase("id")
	if from_gear:
		entry["gear"] = true
	RunLog.record_route(entry)


## A boon's log form: id and tier, plus the upgrade path for a two-axis dice mod ("AB").
func _log_entry(effect: Effect, tier: int) -> Dictionary:
	var entry : Dictionary = {"id": effect.id, "tier": tier}
	if effect is GeneratorEffect and (effect as GeneratorEffect).eased:
		entry["eased"] = true   # the ease upgrade keeps the id; the log marks it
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
	next_leak = floor_data.leak_base + stream("economy").randi_range(0, floor_data.leak_spread)


# Streams: frontier (rooms, boss, room families), economy (leak, floor rise), offer (boon cards and generated mods),
# dice (die rolls, Lucky samples, random-pair faces), tokens (die-valued token rolls), monster (random placements).
## A per-system stream: stateful, for draws no preview repeats; separate streams keep one system from shifting another.
func stream(stream_name: String) -> RandomNumberGenerator:
	if not _stream_dict.has(stream_name):
		var rng := RandomNumberGenerator.new()
		rng.seed = hash([run_seed, stream_name])
		_stream_dict[stream_name] = rng
	return _stream_dict[stream_name]


# Used where a preview repeats the draw (generator spots, token placer procs, Resonance spread): the same key gives the
# same answer however often it is asked, so the preview shows where the commit will land and Cancel cannot re-roll it.
## A draw keyed on the run seed, the room, the combat round (+ round_offset: 1 = next round's draw, for previews) and the caller's key.
func keyed_rng(key: Array, round_offset: int = 0) -> RandomNumberGenerator:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash([run_seed, rooms_advanced, combat_round + round_offset] + key)
	return rng


## One element of a list drawn from an rng (null from an empty list).
func pick_from(list: Array, rng: RandomNumberGenerator) -> Variant:
	return list[rng.randi_range(0, list.size() - 1)] if not list.is_empty() else null


## Shuffles a list in place from an rng (Fisher-Yates).
func shuffle_with(list: Array, rng: RandomNumberGenerator) -> void:
	for i in range(list.size() - 1, 0, -1):
		var j : int = rng.randi_range(0, i)
		var held = list[i]
		list[i] = list[j]
		list[j] = held

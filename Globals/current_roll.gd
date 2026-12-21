extends Rollables

# Shared roll data + the pure resolver.
# Owners publish here: the controller writes current_player_pattern on commit, the controller writes the projected current_monster_pattern (planning entry + commit).

## the committed player pattern
var current_player_pattern = [1, 2, 3, 0]

## this round's monster pattern.
var current_monster_pattern = [3, 3, 1, 0]
## this round's extra monster hits (after anti), published with current_monster_pattern
var current_monster_extra_list : Array[int] = []

# Anti floors per factor. Player: published by the controller at commit = each column's die minimum (floor-at-own-minimum). Monster: base/mult floor at 1, anti strips to 0 (owner 12-10).
var current_min_list = [1, 1, 0, 0]
var current_monster_min_list = [1, 1, 0, 0]

## upcoming round's pattern
var next_pattern: Pattern   

# Per-hit + block amounts published by the FSM right before each attack, read by the damage-number zone.
var player_damage : int
var monster_damage : int
var player_blocked : int
var monster_blocked : int

var attack_stagger : float = 0.3  # delay between each hit/miss pop (read by combat_state._apply_attack)


# --- Resolver --------------------------------------------------------------
# compute_outcome is the single resolver — both the FSM (via combat_state._on_turn_resolving) and the preview UI use it.

# Column order IS role order, so read left->right; anti_type = the ANTI-column die's element.
## Projects dice into a pattern [base, mult, anti, anti_type].
func get_pattern_from_dice(face_value_list: Array, element_list: Array) -> Array:
	return [
		face_value_list[RollIndex.BASE],   # col 0
		face_value_list[RollIndex.MULT],   # col 1
		face_value_list[RollIndex.ANTI],   # col 2
		element_list[RollIndex.ANTI], # anti_type = anti die's element
	]


# Applies anti both ways on COPIES, returns per-side numbers.
## the board's damage modifiers the FSM resolves with (published by the controller at commit; LedgerEvent.to_dictionary shape)
var current_ledger_mods : Dictionary = {}


# player_min = the floor-at-own-minimum list (each player factor's die minimum); empty = the published current_min_list.
# mods = the board's damage modifiers (LedgerEvent.to_dictionary); missing keys read as none.
## Pure, side-effect-free outcome for both sides; monster_extra hits join the monster's ledger after anti.
func compute_outcome(player_pattern: Array, monster_pattern: Array, monster_extra: Array = [], player_min: Array = [], mods: Dictionary = {}) -> Dictionary:
	var floor_list : Array = player_min if not player_min.is_empty() else current_min_list
	var p := player_pattern.duplicate()
	var m := monster_pattern.duplicate()
	var base_before_armor : int = p[RollIndex.BASE]   # Vuln doubles the hit before armor (owner 12-20)

	# monster base armor / evasion always cut the player's BASE / MULT (after pierce / accuracy), obeying the floor
	p[RollIndex.BASE] = max(p[RollIndex.BASE] - int(mods.get("armor", 0)), mini(floor_list[RollIndex.BASE], p[RollIndex.BASE]))
	p[RollIndex.MULT] = max(p[RollIndex.MULT] - int(mods.get("evasion", 0)), mini(floor_list[RollIndex.MULT], p[RollIndex.MULT]))

	# player's anti cuts the monster's roll at the player's anti_type (doubled on a chip with Vuln exposure)
	var p_at: int = p[RollIndex.ANTI_TYPE]
	var cut : int = p[RollIndex.ANTI] * (2 if p_at in mods.get("exposure", []) else 1)
	m[p_at] = max(m[p_at] - cut, current_monster_min_list[p_at])

	# monster's (now-updated) anti cuts the player's roll at the monster's anti_type
	var m_at: int = m[RollIndex.ANTI_TYPE]
	p[m_at] = max(p[m_at] - m[RollIndex.ANTI], mini(floor_list[m_at], p[m_at]))   # never below the die's own minimum (GDD §3.4)

	var player_hits : Dictionary = _player_hits(p, mods, base_before_armor)
	var monster_ledger : Array[int] = []
	for _i in m[RollIndex.MULT]:
		monster_ledger.append(m[RollIndex.BASE])
	monster_ledger.append_array(monster_extra)
	var shield_left : int = int(mods.get("shield", 0)) + player_hits.doubled * int(mods.get("bulwark", 0))
	var absorbed : int = 0
	var kept : Array[int] = []
	for amount in monster_ledger:
		var take : int = mini(amount, shield_left)
		shield_left -= take
		absorbed += take
		if amount - take > 0:
			kept.append(amount - take)
	var payback : Array[int] = []   # Shield discharge / reflect, paid as extra player hits
	if int(mods.get("discharge_mult", 0)) > 0 and shield_left > 0:
		payback.append(shield_left * int(mods.discharge_mult))
	if int(mods.get("reflect_percent", 0)) > 0 and absorbed > 0:
		payback.append(floori(absorbed * int(mods.reflect_percent) / 100.0))
	var player_ledger : Array[int] = player_hits.ledger
	player_ledger.append_array(payback)
	var player_side : Dictionary = _side(player_ledger, p, player_pattern, payback.size())
	player_side["vuln_bonus"] = player_hits.vuln_bonus
	player_side["puncture_bonus"] = player_hits.puncture_bonus
	player_side["payback"] = payback.reduce(func(sum, amount): return sum + amount, 0)
	var monster_side : Dictionary = _side(kept, m, monster_pattern, monster_extra.size())
	monster_side["shielded"] = absorbed
	monster_side["hits"] = m[RollIndex.MULT]   # hits after anti; shield absorbs damage, it does not remove hits
	return { "player": player_side, "monster": monster_side }


# Puncture adds to every landed hit (twice on the first puncture_echo hits); the first vuln_charges hits are then doubled.
# Vuln doubles before armor (owner 12-20): a doubled hit is 2a - b (a = pre-armor BASE + Puncture, b = the armor actually cut), i.e. the normal hit plus a.
# vuln_bonus counts that added a per doubled hit; puncture_bonus counts each hit's Puncture once.
## The player's hit list after Puncture and Vuln, how many hits Vuln doubled, and what each added.
func _player_hits(p: Array, mods: Dictionary, base_before_armor: int) -> Dictionary:
	var ledger : Array[int] = []
	var doubled : int = 0
	var vuln_bonus : int = 0
	var puncture_bonus : int = 0
	var puncture : int = int(mods.get("puncture", 0))
	for i in p[RollIndex.MULT]:
		var hit_puncture : int = puncture * (2 if i < int(mods.get("puncture_echo", 0)) else 1)
		var amount : int = p[RollIndex.BASE] + hit_puncture
		puncture_bonus += hit_puncture
		if i < int(mods.get("vuln_charges", 0)):
			var before_armor : int = base_before_armor + hit_puncture
			vuln_bonus += before_armor
			amount += before_armor
			doubled += 1
		ledger.append(amount)
	return {"ledger": ledger, "doubled": doubled, "vuln_bonus": vuln_bonus, "puncture_bonus": puncture_bonus}


# total derives from the ledger; per_hit / hits / blocked / misses stay as derived fields for the existing readers.
## Builds one side's outcome around its damage ledger (the ordered list of damage instances this attack will apply).
func _side(ledger: Array[int], reduced: Array, initial: Array, extra_count: int) -> Dictionary:
	var total : int = 0
	for amount in ledger:
		total += amount
	return {
		"ledger": ledger,
		"per_hit": reduced[RollIndex.BASE],
		"hits": ledger.size() - extra_count,   # real hits only: extra hits (Toxic) and payback (discharge / reflect) are not MULT
		"total": total,
		"blocked": initial[RollIndex.BASE] - reduced[RollIndex.BASE],
		"misses": initial[RollIndex.MULT] - reduced[RollIndex.MULT],
		"extra_count": extra_count,
	}

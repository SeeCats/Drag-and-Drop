extends Rollables

# Shared roll data + the pure resolver.
# Owners publish here: the controller writes current_player_pattern on commit, the controller writes the projected current_monster_pattern (planning entry + commit).

## the committed player pattern
var current_player_pattern = [1, 2, 3, 0]

## this round's monster pattern.
var current_monster_pattern = [3, 3, 1, 0]
## this round's extra monster hits (after anti), published with current_monster_pattern
var current_monster_extra_list : Array[int] = []

# Anti floors per factor (base/mult floor at 1, anti strips to 0).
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
## Pure, side-effect-free outcome for both sides; monster_extra hits join the monster's ledger after anti.
func compute_outcome(player_pattern: Array, monster_pattern: Array, monster_extra: Array = []) -> Dictionary:
	var p := player_pattern.duplicate()
	var m := monster_pattern.duplicate()
	
	# player's anti cuts the monster's roll at the player's anti_type
	var p_at: int = p[RollIndex.ANTI_TYPE]
	m[p_at] = max(m[p_at] - p[RollIndex.ANTI], current_monster_min_list[p_at])
	
	# monster's (now-updated) anti cuts the player's roll at the monster's anti_type
	var m_at: int = m[RollIndex.ANTI_TYPE]
	p[m_at] = max(p[m_at] - m[RollIndex.ANTI], current_min_list[m_at])
	return { "player": _side(p, player_pattern), "monster": _side(m, monster_pattern, monster_extra) }


# Entries are uniform (base repeated mult times) until effects exist to vary them; total derives from the ledger, and per_hit/hits stay as derived fields for the existing readers.
## Builds one side's outcome around its damage ledger. The ledger is the ordered list of damage instances this attack will apply.
func _side(reduced: Array, initial: Array, extra: Array = []) -> Dictionary:
	var ledger : Array[int] = []
	for _i in reduced[RollIndex.MULT]:
		ledger.append(reduced[RollIndex.BASE])
	ledger.append_array(extra)
	var total : int = 0
	for amount in ledger:
		total += amount
	return {
		"ledger": ledger,
		"per_hit": reduced[RollIndex.BASE],
		"hits": ledger.size(),
		"total": total,
		"blocked": initial[RollIndex.BASE] - reduced[RollIndex.BASE],
		"misses": initial[RollIndex.MULT] - reduced[RollIndex.MULT],
		"extra_count": extra.size(),
	}

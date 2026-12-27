extends Effect
class_name DiceModEffect

# A dice mod (launch roster): reshapes one die's faces through the GDD §4 stages ADD → REMOVE → MAP → MULT → COPY → FINAL.
# Never dispatched; the controller rebuilds every die's faces at each round start from the held dice mods (build_faces).
# Two-axis mods record each tier-up's path: "A" raises the added faces by 1, "B" adds one more of them.

enum Kind { INNATE, ADD_FIVE, INSERT_144, RANDOM_PAIR, CONDITIONAL_POOL }

@export var kind : Kind = Kind.ADD_FIVE
## the die this mod reshapes
@export var element : Rollables.Element = Rollables.Element.RED
## one "A" / "B" per tier above 1 (two-axis mods)
@export var path_list : Array[String] = []
## CONDITIONAL_POOL: the token that must be up at round start, and whether it is read on the monster's chips
@export var condition_glyph : Glyph
@export var condition_enemy : bool = false
@export var condition_glyph_b : Glyph


## Fills the card text.
func describe(described_tier: int) -> String:
	return description.format({"tier": described_tier, "path": "".join(path_list)})


# Innate: Red removes faces ≤ tier, Green doubles its `tier` highest faces, Blue gets `tier` lucky rolls (applied on the roll type).
## Rebuilds a die's faces from the base [1,2,3,4] and every dice mod aimed at it. pair_picks = this fight's Random-pair face picks.
static func build_faces(die_element: int, mod_list: Array, condition_met: Callable, pair_picks: Dictionary) -> Array[int]:
	var faces : Array[int] = [1, 2, 3, 4]
	var innate : int = 1
	for mod in mod_list:
		if mod.element != die_element:
			continue
		match mod.kind:
			Kind.INNATE:
				innate = maxi(innate, mod.tier)
			Kind.ADD_FIVE:
				faces.append_array(mod._two_axis([5]))
			Kind.INSERT_144:
				faces.append(1)
				faces.append_array(mod._two_axis([4, 4]))
			Kind.CONDITIONAL_POOL:
				if condition_met.call(mod):
					faces.append_array(mod._two_axis([6]))
	if die_element == Rollables.Element.RED:
		faces.assign(faces.filter(func(f): return f > innate))
		if faces.is_empty():
			faces.assign([innate + 1])
	# MAP (GDD §4 pipeline ADD → REMOVE → MAP → MULT): Random-pair's +N lands before Green's doubling (owner 12-25: [1,2,4,10], not [1,2,4,9]).
	for mod in mod_list:
		if mod.element == die_element and mod.kind == Kind.RANDOM_PAIR:
			var bonus_faces : Array = mod._two_axis([1, 1])   # count = faces touched, value = the bonus
			var picks : Array = pair_picks.get(mod.id, [])
			if picks.size() != bonus_faces.size():
				picks = []
				var pool : Array = range(faces.size())
				RunState.shuffle_with(pool, RunState.stream("dice"))
				picks = pool.slice(0, mini(bonus_faces.size(), faces.size()))
				pair_picks[mod.id] = picks
			for i in picks.size():
				if picks[i] < faces.size():
					faces[picks[i]] += bonus_faces[i]
	# MULT: Green doubles its highest face(s), after MAP.
	if die_element == Rollables.Element.GREEN:
		var order : Array = range(faces.size())
		order.sort_custom(func(a, b): return faces[a] > faces[b])
		for k in mini(innate, faces.size()):
			faces[order[k]] *= 2
	return faces


## The Blue die's innate lucky roll count from the held innate mods (1 = base).
static func blue_lucky_count(mod_list: Array) -> int:
	var count : int = 1
	for mod in mod_list:
		if mod.kind == Kind.INNATE and mod.element == Rollables.Element.BLUE:
			count = maxi(count, mod.tier)
	return count


# Path A raises every added face by 1 except Insert's 1 (it stays the tax face); B adds one more copy of the highest added face.
## The faces this two-axis mod adds after its tier-ups.
func _two_axis(start: Array) -> Array[int]:
	var added : Array[int] = []
	added.assign(start)
	for step in path_list:
		if step == "A":
			for i in added.size():
				added[i] += 1
		else:
			added.append(added.max())
	return added

extends RefCounted
class_name BoonCatalog

# Builds every boon the offer screen can show (launch roster 12-08 + owner rulings 12-10), in code from tables.
# Token generators are rolled fresh per offer (owner: every trigger × target combination available).
# Not built yet: Riposte, "every N rerolls" triggers, generator t3, Anti mark breach (monsters have no shield yet).

const G := {
	"ignite": preload("res://combat/effects/modifier/ignite/ignite.tres"),
	"volatility": preload("res://combat/effects/modifier/volatility/volatility.tres"),
	"vuln": preload("res://combat/effects/modifier/vuln/vuln.tres"),
	"puncture": preload("res://combat/effects/modifier/puncture/puncture.tres"),
	"anti_mark": preload("res://combat/effects/modifier/anti_mark/anti_mark.tres"),
	"lucky": preload("res://combat/effects/modifier/lucky/lucky.tres"),
	"stability": preload("res://combat/effects/modifier/stability/stability.tres"),
	"resonance_dice": preload("res://combat/effects/modifier/resonance/resonance_dice.tres"),
	"resonance_slot": preload("res://combat/effects/modifier/resonance/resonance_slot.tres"),
	"shield": preload("res://combat/effects/modifier/shield/shield.tres"),
	"mark": preload("res://combat/effects/modifier/mark/mark.tres"),
	"red_dice": preload("res://combat/effects/modifier/dice_family/red_dice.tres"),
	"green_dice": preload("res://combat/effects/modifier/dice_family/green_dice.tres"),
	"blue_dice": preload("res://combat/effects/modifier/dice_family/blue_dice.tres"),
	"stat": preload("res://combat/effects/modifier/stat/stat.tres"),
}
const ENEMY_FAMILIES : Array[String] = ["ignite", "volatility", "vuln", "puncture", "anti_mark"]
const PLAYER_FAMILIES : Array[String] = ["lucky", "stability", "resonance_dice", "shield", "mark"]
## dice-family glyph id → the die colour its mods reshape (owner 12-17: each colour is its own family)
const DICE_FAMILY : Dictionary = {"red_dice": Rollables.Element.RED, "green_dice": Rollables.Element.GREEN, "blue_dice": Rollables.Element.BLUE}

const T_POST : int = 1 << Effect.Trigger.POST_ROLL
const T_COMMIT : int = 1 << Effect.Trigger.COMMIT
const T_PATTERN : int = 1 << Effect.Trigger.PROJECT_PATTERN
const T_STAGED : int = 1 << Effect.Trigger.STAGED_WRITES
const T_MPROJ : int = 1 << Effect.Trigger.MONSTER_PROJECT
const T_DEATH : int = 1 << Effect.Trigger.TOKEN_DEATH
const T_TROLL : int = 1 << Effect.Trigger.TOKEN_ROLL
const T_LEDGER : int = 1 << Effect.Trigger.LEDGER

# [id, kind, glyph_a, glyph_b, values (index = tier), trigger bits, max tier, description]
const SUFFIXES : Array = [
	["ignite_tempo", SuffixEffect.Kind.IGNITE_TEMPO, "ignite", "", [0, 1, 2, 3], T_COMMIT, 3, "while penetrating, Ignite ticks {value} extra times"],
	["fire_flood", SuffixEffect.Kind.FIRE_FLOOD, "ignite", "", [0, 2, 3, 4], T_COMMIT, 3, "attacking with fire, Ignite deals as if at least {value} were up"],
	["marked_ignite", SuffixEffect.Kind.MARKED_IGNITE, "mark", "ignite", [0, 1, 1, 1], T_COMMIT, 1, "if your Red die carries a Mark, each Ignite tick also deals the Mark's value"],
	["ignite_backlash", SuffixEffect.Kind.IGNITE_BACKLASH, "ignite", "", [0, 1, 1, 1], T_DEATH, 1, "an Ignite that is overwritten deals its damage once more"],
	["ignite_over_vuln", SuffixEffect.Kind.IGNITE_OVER_VULN, "ignite", "vuln", [0, 1, 1, 1], T_DEATH, 1, "an Ignite that overwrites a Vuln deals double damage"],
	["volatility_floor", SuffixEffect.Kind.VOL_FLOOR, "volatility", "", [0, 1, 2, 3], T_TROLL, 3, "with two or more Volatilities up, their rolls' minimum rises by {value}"],
	["volatility_finisher", SuffixEffect.Kind.VOL_FINISHER, "volatility", "", [0, 1, 1, 1], T_COMMIT, 1, "Volatility also pops whenever the pop would be lethal"],
	["lucky_volatility", SuffixEffect.Kind.LUCKY_VOLATILITY, "volatility", "lucky", [0, 1, 1, 1], T_TROLL, 1, "while a Lucky is on your board, Volatility rolls twice and keeps the higher"],
	["stable_volatility", SuffixEffect.Kind.STABLE_VOLATILITY, "volatility", "stability", [0, 1, 1, 1], T_TROLL, 1, "while a Stability is on your board, a lower Volatility roll keeps its old value"],
	["cold_front", SuffixEffect.Kind.COLD_FRONT, "volatility", "", [0, 1, 1, 1], T_COMMIT | T_TROLL, 1, "attacking with cold, next round's Volatility rolls are Lucky"],
	["resonance_echo", SuffixEffect.Kind.RES_ECHO, "resonance_dice", "", [0, 1, 2, 3], T_COMMIT, 3, "while penetrating, a Resonance detonation fires {value} extra times"],
	["resonance_spread", SuffixEffect.Kind.RES_SPREAD, "resonance_dice", "", [0, 33, 66, 100], T_COMMIT, 3, "swapping a Resonance die: {value}% chance it spreads to the swapped die"],
	["resonance_clash", SuffixEffect.Kind.RES_CLASH, "resonance_dice", "", [0, 1, 1, 1], T_COMMIT, 1, "swapping two Resonance dice detonates them"],
	["resonance_rotation", SuffixEffect.Kind.RES_ROTATION, "resonance_dice", "resonance_slot", [0, 1, 1, 1], T_COMMIT, 1, "rotating with two Resonance slots detonates them"],
	["resonant_flare", SuffixEffect.Kind.RESONANT_FLARE, "resonance_dice", "ignite", [0, 1, 1, 1], T_COMMIT, 1, "every Resonance detonation also makes each Ignite tick once"],
	["charged_base", SuffixEffect.Kind.CHARGED_BASE, "resonance_dice", "resonance_slot", [0, 1, 2, 3], T_PATTERN, 3, "attacking with lightning, BASE +{value} per Resonance on your board"],
	["parting_gift", SuffixEffect.Kind.PARTING_GIFT, "lucky", "", [0, 1, 1, 1], T_DEATH, 1, "a token that overwrites a Lucky rolls with Lucky for its whole life"],
	["stable_floor", SuffixEffect.Kind.STABLE_FLOOR, "stability", "", [0, 1, 2, 3], T_POST, 3, "a die carrying Stability has its minimum raised by {value}"],
	["shield_pierce", SuffixEffect.Kind.SHIELD_PIERCE, "shield", "", [0, 2, 3, 4], T_LEDGER, 3, "while penetrating, Shield walls ×{value}"],
	["shield_wall", SuffixEffect.Kind.SHIELD_WALL, "shield", "", [0, 1, 2, 3], T_POST, 3, "with three Shields on your board, every die's minimum rises by {value}"],
	["shield_discharge", SuffixEffect.Kind.SHIELD_DISCHARGE, "shield", "", [0, 1, 2, 3], T_LEDGER, 3, "unspent shield deals ×{value} its amount"],
	["shield_reflect", SuffixEffect.Kind.SHIELD_REFLECT, "shield", "", [0, 50, 100, 200], T_LEDGER, 3, "shield absorbed is dealt back at {value}%"],
	["shield_over_mark", SuffixEffect.Kind.SHIELD_OVER_MARK, "shield", "mark", [0, 1, 1, 1], T_DEATH, 1, "a Shield that overwrites a Mark gains the Mark's value as pips"],
	["vuln_weight", SuffixEffect.Kind.VULN_WEIGHT, "vuln", "", [0, 1, 2, 3], T_PATTERN, 3, "while a Vuln is on the monster, BASE +{value}"],
	["vuln_compound", SuffixEffect.Kind.VULN_COMPOUND, "vuln", "", [0, 1, 1, 1], T_DEATH, 1, "a Vuln that overwrites a Vuln gains its pips"],
	["vuln_convergence", SuffixEffect.Kind.VULN_CONVERGENCE, "vuln", "", [0, 1, 2, 3], T_PATTERN, 3, "with two Vulns up, add a die's value to BASE (t1 lowest, t2 middle, t3 highest)"],
	["vuln_exposure", SuffixEffect.Kind.VULN_EXPOSURE, "vuln", "", [0, 1, 1, 1], T_LEDGER, 1, "the chip a Vuln sits on takes double your anti's cut"],
	["vuln_burn", SuffixEffect.Kind.VULN_BURN, "vuln", "", [0, 1, 1, 1], T_COMMIT, 1, "each Vuln also deals Red's minimum every round"],
	["vuln_bulwark", SuffixEffect.Kind.VULN_BULWARK, "vuln", "", [0, 1, 2, 3], T_LEDGER, 3, "+{value} shield per hit Vuln doubles"],
	["punctures_stack", SuffixEffect.Kind.PUNC_STACK, "puncture", "", [0, 1, 1, 1], T_LEDGER, 1, "every Puncture applies, not only the highest"],
	["puncture_with_vuln", SuffixEffect.Kind.PUNC_WITH_VULN, "puncture", "vuln", [0, 1, 1, 1], T_LEDGER, 1, "while a Vuln is on the monster, Puncture's bonus is doubled"],
	["puncture_over_vuln", SuffixEffect.Kind.PUNC_OVER_VULN, "puncture", "vuln", [0, 2, 3, 4], T_DEATH, 3, "a Puncture that overwrites a Vuln pays ×{value} for its whole life"],
	["puncture_tempo", SuffixEffect.Kind.PUNC_TEMPO, "puncture", "", [0, 1, 2, 3], T_PATTERN, 3, "while a Puncture is on the monster, MULT +{value}"],
	["puncture_echo", SuffixEffect.Kind.PUNC_ECHO, "puncture", "", [0, 1, 2, 3], T_LEDGER, 3, "Puncture applies twice on your first {value} hits"],
	["puncture_temper", SuffixEffect.Kind.PUNC_TEMPER, "puncture", "", [0, 8, 7, 6], T_POST, 3, "after a round with more than {value} Puncture hits, every Puncture gains a pip"],
	["anti_mark_focus", SuffixEffect.Kind.AM_FOCUS, "anti_mark", "", [0, 1, 1, 1], T_MPROJ, 1, "an Anti mark on the chip your anti cuts counts double"],
	["anti_mark_compound", SuffixEffect.Kind.AM_COMPOUND, "anti_mark", "", [0, 1, 1, 1], T_DEATH, 1, "an Anti mark that overwrites an Anti mark gains its value"],
	["anti_mark_bulwark", SuffixEffect.Kind.AM_BULWARK, "anti_mark", "", [0, 1, 2, 3], T_PATTERN, 3, "ANTI +{value} per Anti mark on the monster"],
	["anti_mark_siphon", SuffixEffect.Kind.AM_SIPHON, "anti_mark", "mark", [0, 1, 1, 1], T_PATTERN, 1, "an Anti mark adds its value to a Mark on your matching slot"],
	["anti_mark_aegis", SuffixEffect.Kind.AM_AEGIS, "anti_mark", "", [0, 1, 2, 3], T_LEDGER, 3, "every round, gain shield of each Anti mark's value ×{value}"],
	["mark_pair", SuffixEffect.Kind.MARK_PAIR, "mark", "", [0, 1, 1, 1], T_PATTERN, 1, "a Mark on both a die and its slot doubles"],
	["swap_grows_mark", SuffixEffect.Kind.SWAP_GROWS_MARK, "mark", "", [0, 1, 2, 3], T_COMMIT, 3, "swapping a die carrying a Mark grows its die by +{value}"],
]
# Stable guard / step / pierce: one template, three anti modes.
const STABLE_ANTI : Array = [["stable_guard", Rollables.Element.RED, "blocking"], ["stable_step", Rollables.Element.GREEN, "evading"], ["stable_pierce", Rollables.Element.BLUE, "penetrating"]]
# [family, id, tier_type, values, description]
const PIPS : Array = [
	["ignite", "ignite_pips", TokenApplier.TierType.PIPS, [0, 1, 2, 3], "Ignite is placed with +{value} pips"],
	["vuln", "vuln_pips", TokenApplier.TierType.PIPS, [0, 1, 2, 3], "Vuln is placed with +{value} max pips"],
	["puncture", "puncture_pips", TokenApplier.TierType.PIPS, [0, 1, 2, 3], "Puncture is placed with +{value} pips"],
	["anti_mark", "anti_mark_pips", TokenApplier.TierType.PIPS, [0, 1, 2, 3], "Anti mark is placed with +{value} pips"],
	["lucky", "lucky_pips", TokenApplier.TierType.PIPS, [0, 1, 2, 3], "Lucky rolls {value} more times"],
	["stability", "stability_pips", TokenApplier.TierType.PIPS, [0, 1, 2, 3], "Stability is placed with +{value} pips"],
	["shield", "shield_pips", TokenApplier.TierType.PIPS, [0, 1, 2, 3], "Shield is placed with +{value} pips"],
	["resonance_dice", "resonance_pips", TokenApplier.TierType.PIPS, [0, 2, 4, 6], "Resonance (die form) is placed with +{value} pips"],
	["resonance_slot", "resonance_slot_pips", TokenApplier.TierType.PIPS, [0, 2, 4, 6], "Resonance (slot form) is placed with +{value} pips"],
	["volatility", "volatility_pips", TokenApplier.TierType.DICE_SIZE, [0, 2, 4, 6], "+{value} to max Volatility pips"],
]
# [id, kind, values (index = tier), description]
const STATS : Array = [
	["max_hp_flat", StatEffect.Kind.MAX_HP_FLAT, [0, 5, 5, 5], "+{value} max integrity (stacks)"],
	["max_hp_percent", StatEffect.Kind.MAX_HP_PERCENT, [0, 10, 30, 60], "+{value}% max integrity"],
	["base_pierce", StatEffect.Kind.PIERCE, [0, 1, 1, 1], "+{value} pierce: cancels monster base armor (stacks)"],
	["base_accuracy", StatEffect.Kind.ACCURACY, [0, 1, 1, 1], "+{value} accuracy: cancels monster base evasion (stacks)"],
	["connection_up", StatEffect.Kind.CONNECTION, [0, 20, 35, 50], "+{value}% connection gained"],
]


## Every boon not yet capped, at the tier it would be offered next ({effect, tier}); held = RunState.held_entry(id) lookup.
static func eligible(held: Callable, include_generators: bool = true) -> Array:
	var out : Array = []
	for row in SUFFIXES:
		var suffix := _suffix(row[0], row[1], row[2], row[3], row[4], row[5], row[7])
		if _hybrid_unlocked(suffix):
			_offer_tiered(out, held, suffix, row[6])
	for row in STABLE_ANTI:
		var e := _suffix(row[0], SuffixEffect.Kind.STABLE_ANTI, "stability", "", [0, 1, 2, 3], T_PATTERN, "while a Stability is on your board and you are %s, ANTI +{value}" % row[2])
		e.mode = row[1]
		_offer_tiered(out, held, e, 3)
	for row in PIPS:
		var a := TokenApplier.new()
		a.id = row[1]
		a.glyph = G[row[0]]
		a.tier_type = row[2]
		a.pip_list.assign(row[3])
		a.size_list.assign(row[3])
		a.trigger_list = T_STAGED
		a.description = row[4]
		_offer_tiered(out, held, a, 3)
	for row in STATS:
		var s := StatEffect.new()
		s.id = row[0]
		s.kind = row[1]
		s.value_list.assign(row[2])
		s.description = row[3]
		if s.stacks():
			out.append({"effect": s, "tier": 1})
		else:
			_offer_tiered(out, held, s, 3)
	_offer_dice_mods(out, held)
	if include_generators:
		_offer_generators(out, held)
	return out


# Owner 12-17: a token family shows 1 generator + 2 of its suffixes / pip mods; a dice or stat family shows 3 of its mods.
# A family that runs dry shows fewer cards; empty slots are never filled from another family.
## The boon offer for a room's family ({effect, tier}), generator first.
static func family_offer(family: Glyph, held: Callable) -> Array:
	var card_list : Array = eligible(held, false).filter(func(offer): return in_family(offer.effect, family))
	card_list.shuffle()
	var token_family : bool = _family_id(family) in ENEMY_FAMILIES + PLAYER_FAMILIES
	var out : Array = []
	if token_family:
		var generator = _family_generator(family, held)
		if generator:
			out.append(generator)
	out.append_array(card_list.slice(0, 2 if token_family else 3))
	return out


# Hybrid suffixes belong to both of their glyphs' families (owner 12-17).
## True when a boon card belongs to a room's family.
static func in_family(effect: Effect, family: Glyph) -> bool:
	var family_id : String = _family_id(family)
	if effect is SuffixEffect:
		var suffix := effect as SuffixEffect
		return _family_id(suffix.glyph_a) == family_id or _family_id(suffix.glyph_b) == family_id
	if effect is TokenApplier:
		return _family_id((effect as TokenApplier).glyph) == family_id
	if effect is GeneratorEffect:
		return _family_id((effect as GeneratorEffect).glyph) == family_id
	if effect is DiceModEffect:
		return DICE_FAMILY.get(family_id, -1) == (effect as DiceModEffect).element
	if effect is StatEffect:
		return family_id == "stat"
	return false


# Owner 12-17: a hybrid (a suffix reading two different token families) is offered only once the run holds,
# for each of its two families, a generator and a suffix or pip mod. Same-family pairs (Charged base, Resonance rotation) are not hybrids.
## True for a non-hybrid suffix, or a hybrid whose two families each have a held generator and a held suffix / pip mod.
static func _hybrid_unlocked(suffix: SuffixEffect) -> bool:
	var family_a : String = _family_id(suffix.glyph_a)
	var family_b : String = _family_id(suffix.glyph_b)
	if family_b == "" or family_a == family_b:
		return true
	for family_id in [family_a, family_b]:
		var has_generator := false
		var has_suffix := false
		for grant in RunState.granted_list:
			var held_effect : Effect = grant.effect
			if held_effect is GeneratorEffect and _family_id((held_effect as GeneratorEffect).glyph) == family_id:
				has_generator = true
			elif held_effect is TokenApplier and _family_id((held_effect as TokenApplier).glyph) == family_id:
				has_suffix = true
			elif held_effect is SuffixEffect and (_family_id((held_effect as SuffixEffect).glyph_a) == family_id or _family_id((held_effect as SuffixEffect).glyph_b) == family_id):
				has_suffix = true
		if not (has_generator and has_suffix):
			return false
	return true


## A glyph's family id; Resonance's slot form counts as its die form.
static func _family_id(glyph: Glyph) -> String:
	if glyph == null:
		return ""
	return "resonance_dice" if glyph.id == "resonance_slot" else glyph.id


# A held t1 generator of the family and a fresh one are equally likely when both exist.
## One generator card for a token family: a held t1 one at t2, or a fresh random one not already held.
static func _family_generator(family: Glyph, held: Callable):
	var family_id : String = _family_id(family)
	var candidate_list : Array = []
	for grant in RunState.granted_list:
		if grant.effect is GeneratorEffect and grant.tier < 2 and _family_id(grant.effect.glyph) == family_id:
			candidate_list.append({"effect": grant.effect, "tier": 2})
	for _i in 8:   # a fresh roll can repeat a held id; a few retries are plenty
		var generator := _random_generator(family_id)
		if not held.call(generator.id):
			candidate_list.append({"effect": generator, "tier": 1})
			break
	return candidate_list.pick_random() if not candidate_list.is_empty() else null


## Adds a tiered boon at held tier + 1 unless it is at its cap.
static func _offer_tiered(out: Array, held: Callable, effect: Effect, cap: int) -> void:
	var held_entry = held.call(effect.id)
	var next : int = (held_entry.tier if held_entry else 0) + 1
	if next <= cap:
		out.append({"effect": effect, "tier": next})


## Builds one suffix card.
static func _suffix(id: String, kind: int, a: String, b: String, values: Array, bits: int, text: String) -> SuffixEffect:
	var e := SuffixEffect.new()
	e.id = id
	e.kind = kind as SuffixEffect.Kind
	e.glyph_a = G.get(a)
	e.glyph_b = G.get(b) if b != "" else null
	e.value_list.assign(values)
	e.trigger_list = bits
	e.description = text
	return e


# Innate upgrades start at t2 (t1 is the die's built-in trait). Two-axis mods upgrade on a random path, named on the card.
## Adds the dice mods: innate upgrades, Add a 5, Insert 1-4-4, Random-pair bonus, Conditional pool (one per token, rolled die).
static func _offer_dice_mods(out: Array, held: Callable) -> void:
	var words : Array[String] = ["Red", "Green", "Blue"]
	var innate_text : Array[String] = ["Red removes its faces up to {tier}", "Green doubles its {tier} highest faces", "Blue rolls {tier} extra times, keeps the highest"]
	for element in 3:
		var innate := DiceModEffect.new()
		innate.id = "innate_%s" % words[element].to_lower()
		innate.kind = DiceModEffect.Kind.INNATE
		innate.element = element as Rollables.Element
		innate.description = innate_text[element]
		var held_innate = held.call(innate.id)
		var next : int = maxi(held_innate.tier if held_innate else 1, 1) + 1
		if next <= 3:
			out.append({"effect": innate, "tier": next})
		for spec in [["add_five", DiceModEffect.Kind.ADD_FIVE, "add a 5 to the %s die"], ["insert_144", DiceModEffect.Kind.INSERT_144, "add 1-4-4 to the %s die"], ["random_pair", DiceModEffect.Kind.RANDOM_PAIR, "+1 to two random %s faces each fight"]]:
			var mod := DiceModEffect.new()
			mod.id = "%s_%s" % [spec[0], words[element].to_lower()]
			mod.kind = spec[1]
			mod.element = element as Rollables.Element
			_offer_two_axis(out, held, mod, (spec[2] as String) % words[element] + " (path {path})")
	var tokens : Array = ENEMY_FAMILIES + PLAYER_FAMILIES
	var token : String = tokens.pick_random()
	var cond := DiceModEffect.new()
	cond.element = randi_range(0, 2) as Rollables.Element
	cond.id = "conditional_pool_%s_%s" % [token, words[cond.element].to_lower()]
	cond.kind = DiceModEffect.Kind.CONDITIONAL_POOL
	cond.condition_glyph = G[token]
	cond.condition_glyph_b = G["resonance_slot"] if token == "resonance_dice" else null
	cond.condition_enemy = token in ENEMY_FAMILIES
	_offer_two_axis(out, held, cond, "while %s %s is up, add a 6 to the %s die (path {path})" % ["the enemy has" if cond.condition_enemy else "you have", token.replace("_dice", "").replace("_", " "), words[cond.element]])


## Adds a two-axis dice mod at its next tier, extending a held one's path with a random A or B.
static func _offer_two_axis(out: Array, held: Callable, mod: DiceModEffect, text: String) -> void:
	var held_entry = held.call(mod.id)
	var next : int = (held_entry.tier if held_entry else 0) + 1
	if next > 3:
		return
	if held_entry:
		mod.path_list.assign(held_entry.effect.path_list)
		mod.path_list.append(["A", "B"].pick_random())
	mod.description = text
	out.append({"effect": mod, "tier": next})


# t1 → t2 keeps the card (same trigger, same rolled aimed target); t3 is not built, so generators cap at t2.
## Adds fresh random generator cards, plus each held t1 generator at t2.
static func _offer_generators(out: Array, held: Callable) -> void:
	for grant in RunState.granted_list:
		if grant.effect is GeneratorEffect and grant.tier < 2:
			out.append({"effect": grant.effect, "tier": 2})
	for _i in _trigger_options().size():   # one generator entry per trigger option (owner 12-10: each weighs like any other mod)
		var g := _random_generator()
		if not held.call(g.id):
			out.append({"effect": g, "tier": 1})


# Owner 12-10: every keyed swap variant (each colour, each slot) weighs the same as any other trigger.
# The three anti-mode triggers are curated: each makes only its own three tokens.
const MODE_FAMILIES : Dictionary = {
	GeneratorEffect.Cue.BLOCKING: ["ignite", "vuln", "shield"],
	GeneratorEffect.Cue.EVADING: ["resonance_dice", "stability", "puncture"],
	GeneratorEffect.Cue.PENETRATING: ["lucky", "volatility", "anti_mark"],
}


## Every trigger option as [cue, key_by, key_value], one entry per keyed swap variant.
static func _trigger_options() -> Array:
	var C := GeneratorEffect.Cue
	var out : Array = []
	for cue in [C.FIGHT_START, C.ROUND_TOP, C.MONSTER_EMPTY, C.ROTATE, C.BLOCKING, C.EVADING, C.PENETRATING,
			C.ATTACK_FIRE, C.ATTACK_LIGHTNING, C.ATTACK_COLD, C.BASE_HIGHEST, C.MULT_HIGHEST]:
		out.append([cue, GeneratorEffect.KeyBy.NONE, 0])
	for cue in [C.SWAP, C.SWAPPED]:
		for key in [GeneratorEffect.KeyBy.COLOR, GeneratorEffect.KeyBy.SLOT]:
			for value in 3:
				out.append([cue, key, value])
	return out


# family_id "" = any token; a given family only rolls the anti-mode triggers curated for it.
## One random generator card: a trigger option (uniform), then a token (curated for anti-mode triggers), then targets.
static func _random_generator(family_id: String = "") -> GeneratorEffect:
	var g := GeneratorEffect.new()
	var option_list : Array = _trigger_options()
	if family_id != "":
		option_list = option_list.filter(func(o): return not MODE_FAMILIES.has(o[0]) or family_id in MODE_FAMILIES[o[0]])
	var option : Array = option_list.pick_random()
	g.trigger = option[0]
	g.key_by = option[1]
	g.key_value = option[2]
	var family : String = family_id
	if family == "":
		family = MODE_FAMILIES[g.trigger].pick_random() if MODE_FAMILIES.has(g.trigger) else (ENEMY_FAMILIES + PLAYER_FAMILIES).pick_random()
	var enemy : bool = family in ENEMY_FAMILIES
	g.glyph = G[family]
	g.slot_glyph = G["resonance_slot"] if family == "resonance_dice" else G[family]
	g.enemy = enemy
	var T := GeneratorEffect.Target
	if enemy:
		g.target_t1 = [T.RANDOM_CHIP, T.EMPTY_CHIP].pick_random()   # owner 12-17: t1 never aims at a cell holding a token
		g.target_t2 = [T.CHIP_BASE, T.CHIP_MULT, T.CHIP_ANTI].pick_random()
	else:
		g.target_t1 = [T.RANDOM_POSITION, T.RANDOM_DIE, T.RANDOM_SLOT, T.EMPTY_DIE, T.EMPTY_SLOT].pick_random()
		g.target_t2 = [T.SLOT_BASE, T.SLOT_MULT, T.SLOT_ANTI, T.DIE_RED, T.DIE_GREEN, T.DIE_BLUE, T.LOWEST_DIE, T.HIGHEST_DIE, T.LOWEST_SLOT, T.HIGHEST_SLOT].pick_random()
	g.trigger_list = GeneratorEffect.trigger_bits(g.trigger)
	g.id = "gen_%s_%s_%d_%d_%d_%d" % [family, GeneratorEffect.Cue.keys()[g.trigger].to_lower(), g.key_by, g.key_value, g.target_t1, g.target_t2]
	g.description = "token generator"
	return g

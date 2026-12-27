extends RefCounted
class_name BoonCatalog

# Builds every boon the offer screen can show (launch roster 12-08 + owner rulings 12-10), in code from tables.
# Token generators: one per token (owner 12-22); an offer for a held token's generator is its pips upgrade (tier + 1, up to 4).
# Triggers are tiered by token (TRIGGER_RATE); value-reading, fight-start and monster-empty triggers are retired (owner 12-21 / 12-22).
# Not built yet: Riposte, Anti mark breach (monsters have no shield yet). The pips suffixes left the pool 12-22 (they became generator upgrades).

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
	["mark_pair", SuffixEffect.Kind.MARK_PAIR, "mark", "", [0, 1, 1, 1], T_PATTERN, 1, "a Mark on both a die and its slot doubles"],
	["swap_grows_mark", SuffixEffect.Kind.SWAP_GROWS_MARK, "mark", "", [0, 1, 2, 3], T_COMMIT, 3, "swapping a die carrying a Mark grows its die by +{value}"],
]
# Stable guard / step / pierce: one template, three anti modes.
const STABLE_ANTI : Array = [["stable_guard", Rollables.Element.RED, "blocking"], ["stable_step", Rollables.Element.GREEN, "evading"], ["stable_pierce", Rollables.Element.BLUE, "penetrating"]]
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
	RunState.shuffle_with(card_list, RunState.stream("offer"))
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


# Owner 12-22: one generator per token; while one is held, its offer is an upgrade, pips (next tier, up to the token's max_tier()) or ease
# (one step: an eased copy at the same tier, which replaces the held one on grant), drawn evenly from what is left. Target is not designed.
## One generator card for a token family: an upgrade of the held one, or a fresh tier-1 one.
static func _family_generator(family: Glyph, _held: Callable):
	var family_id : String = _family_id(family)
	for grant in RunState.granted_list:
		if grant.effect is GeneratorEffect and _family_id(grant.effect.glyph) == family_id:
			var held_generator : GeneratorEffect = grant.effect
			var upgrade_list : Array = []
			if grant.tier < held_generator.max_tier():
				upgrade_list.append({"effect": held_generator, "tier": grant.tier + 1})
			if not held_generator.eased:
				var eased_copy : GeneratorEffect = held_generator.duplicate()
				eased_copy.eased = true
				upgrade_list.append({"effect": eased_copy, "tier": grant.tier})
			return RunState.pick_from(upgrade_list, RunState.stream("offer"))
	return {"effect": _random_generator(family_id), "tier": 1}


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
	# Conditional pool retired (owner 12-22, inbox 2026.12.22_16.46 item 9).


## Adds a two-axis dice mod at its next tier, extending a held one's path with a random A or B.
static func _offer_two_axis(out: Array, held: Callable, mod: DiceModEffect, text: String) -> void:
	var held_entry = held.call(mod.id)
	var next : int = (held_entry.tier if held_entry else 0) + 1
	if next > 3:
		return
	if held_entry:
		mod.path_list.assign(held_entry.effect.path_list)
		mod.path_list.append(RunState.pick_from(["A", "B"], RunState.stream("offer")))
	mod.description = text
	out.append({"effect": mod, "tier": next})


## Adds one generator card per token: the held one's next pips upgrade, or a fresh one.
static func _offer_generators(out: Array, held: Callable) -> void:
	for family in ENEMY_FAMILIES + PLAYER_FAMILIES:
		var card = _family_generator(G[family], held)
		if card:
			out.append(card)


# Owner 12-21 / 12-22 (inbox 2026.12.22_16.46): a token rolls only the triggers of its rate tier (rates for a player choosing
# uniformly among the 9 moves). 33%: its colour in ANTI / BASE / MULT. 22%: the keyed swaps and rotate. 11%: one exact move.
const TRIGGER_RATE : Dictionary = {
	"ignite": 33, "resonance_dice": 33, "volatility": 33,
	"vuln": 22, "stability": 22, "puncture": 22, "lucky": 22, "anti_mark": 22,
	"mark": 11, "shield": 11,
}
## the colour each 33% token reads (Red → Ignite, Green → Resonance, Blue → Volatility; owner 12-22)
const RATE_33_COLOR : Dictionary = {"ignite": 0, "resonance_dice": 1, "volatility": 2}


## A token's trigger options as [cue, key_by, key_value, key_value_b], each weighing the same.
static func _trigger_options(family_id: String) -> Array:
	var C := GeneratorEffect.Cue
	var K := GeneratorEffect.KeyBy
	var out : Array = []
	match TRIGGER_RATE.get(family_id, 22):
		33:
			var colour : int = RATE_33_COLOR[family_id]
			out.append([[C.BLOCKING, C.EVADING, C.PENETRATING][colour], K.NONE, 0, 0])
			out.append([[C.ATTACK_FIRE, C.ATTACK_LIGHTNING, C.ATTACK_COLD][colour], K.NONE, 0, 0])
			out.append([C.MULT_COLOR, K.COLOR, colour, 0])
		22:   # owner 12-22: picked colour, starting slot, landing slot (3 each); displaced colour and rotate are cut
			for value in 3:
				out.append([C.SWAP, K.COLOR, value, 0])
				out.append([C.SWAP, K.SLOT, value, 0])
				out.append([C.SWAPPED, K.SLOT, value, 0])
		11:
			for cue in [C.PASS, C.ROTATE_RIGHT, C.ROTATE_LEFT]:
				out.append([cue, K.NONE, 0, 0])
			for cue in [C.SWAP_COLOR_PAIR, C.SWAP_SLOT_PAIR]:
				for picked in 3:
					for dropped in 3:
						if picked != dropped:
							out.append([cue, K.COLOR if cue == C.SWAP_COLOR_PAIR else K.SLOT, picked, dropped])
	return out


# family_id "" = any token.
## One random generator card: a token, then one of its tier's triggers (uniform), then a t1 target.
static func _random_generator(family_id: String = "") -> GeneratorEffect:
	var g := GeneratorEffect.new()
	var family : String = family_id if family_id != "" else RunState.pick_from(ENEMY_FAMILIES + PLAYER_FAMILIES, RunState.stream("offer"))
	var option : Array = RunState.pick_from(_trigger_options(family), RunState.stream("offer"))
	g.trigger = option[0]
	g.key_by = option[1]
	g.key_value = option[2]
	g.key_value_b = option[3]
	var enemy : bool = family in ENEMY_FAMILIES
	g.glyph = G[family]
	g.slot_glyph = G["resonance_slot"] if family == "resonance_dice" else G[family]
	g.enemy = enemy
	var T := GeneratorEffect.Target
	if enemy:
		g.target_t1 = RunState.pick_from([T.RANDOM_CHIP, T.EMPTY_CHIP], RunState.stream("offer"))   # owner 12-17: t1 never aims at a cell holding a token
	elif family == "resonance_dice":
		g.target_t1 = T.RANDOM_POSITION   # owner 12-22: Resonance always lands on a random die or slot (it needs both halves)
	else:
		g.target_t1 = RunState.pick_from([T.RANDOM_POSITION, T.RANDOM_DIE, T.RANDOM_SLOT, T.EMPTY_DIE, T.EMPTY_SLOT], RunState.stream("offer"))
	g.trigger_list = GeneratorEffect.trigger_bits(g.trigger)
	g.id = "gen_%s_%s_%d_%d_%d_%d" % [family, GeneratorEffect.Cue.keys()[g.trigger].to_lower(), g.key_by, g.key_value, g.key_value_b, g.target_t1]
	g.description = "token generator"
	return g

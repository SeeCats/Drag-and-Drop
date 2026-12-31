extends RefCounted
class_name BoonCatalog

# Builds every boon the offer screen can show (launch roster 12-08 + owner rulings 12-10), in code from tables.
# Token generators: one per token (owner 12-22); a held token's offers are its pips upgrade, its ease upgrade and other triggers of the same rate tier (owner 12-30).
# Triggers are tiered by token (TRIGGER_RATE); value-reading, fight-start and monster-empty triggers are retired (owner 12-21 / 12-22).
# Not built yet: Anti mark breach (monsters have no shield yet). The pips suffixes left the pool 12-22 (they became generator upgrades).
# Every other suffix left the pool 12-26; OFFERED_SUFFIX_LIST names the ones allowed back (the five owner suffixes, 12-31).

## the passive none (owner 12-31); loaded by path, so it works before the editor registers the class name
const NONE_EFFECT := preload("res://combat/effects/none_effect.gd")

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
	"resonance_clone": preload("res://combat/effects/modifier/resonance/resonance_clone.tres"),
	"shield": preload("res://combat/effects/modifier/shield/shield.tres"),
	"charge_orb": preload("res://combat/effects/modifier/charge_orb/charge_orb.tres"),
	"mark": preload("res://combat/effects/modifier/mark/mark.tres"),
	"red_dice": preload("res://combat/effects/modifier/dice_family/red_dice.tres"),
	"green_dice": preload("res://combat/effects/modifier/dice_family/green_dice.tres"),
	"blue_dice": preload("res://combat/effects/modifier/dice_family/blue_dice.tres"),
	"stat": preload("res://combat/effects/modifier/stat/stat.tres"),
}
# Ignite is retired (owner 12-30); Anti mark and Shield became slot-only (owner 12-31). Their glyphs and interpreters stay.
const ENEMY_FAMILIES : Array[String] = ["ignite", "volatility", "vuln", "puncture"]   # Ignite back 12-31 as a monster slot token
## Lucky, Stability, Mark, Anti mark and Shield have no generator: they exist only as one-round slot bonuses (owner 12-26 / 12-29 / 12-31)
const PLAYER_FAMILIES : Array[String] = ["resonance_dice", "charge_orb"]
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

## ids of the suffixes that can be offered; the rest of SUFFIXES and STABLE_ANTI is retired
const OFFERED_SUFFIX_LIST : Array[String] = ["vol_guard", "vuln_guard", "punc_guard", "charge_guard", "ignite_head_start", "ignite_guard", "res_clone", "res_ward", "vol_lucky", "vuln_mark", "punc_stability", "charge_anchor"]

# [id, kind, glyph_a, glyph_b, values (index = tier), trigger bits, max tier, description]
const SUFFIXES : Array = [
	# owner suffix ideas 12-30, one per token family (built 12-31); they place one-round slot tokens on the STAGED_WRITES step
	["res_clone", SuffixEffect.Kind.RES_CLONE, "resonance_dice", "", [0, 1, 2], T_STAGED, 2, "each Resonance pair that detonates puts a Clone {where}. A die token on a Clone fires twice; a Resonance die on it detonates twice and puts the next Clone"],   # owner 12-31 16:20 (Clone on detonation)
	# owner 12-31 18:39: Shield access, one per family; ordinary one-round Shields with no pips
	["vol_guard", SuffixEffect.Kind.VOL_GUARD, "volatility", "", [0, 1], T_STAGED, 1, "each Volatility you generate puts a Shield on a random slot"],
	["vuln_guard", SuffixEffect.Kind.VULN_GUARD, "vuln", "", [0, 1], T_STAGED, 1, "with a Vuln on the monster, a swap that rerolls BASE puts a Shield on your BASE slot"],
	["punc_guard", SuffixEffect.Kind.PUNC_GUARD, "puncture", "", [0, 1], T_STAGED, 1, "with a Puncture on the monster, a swap that rerolls MULT puts a Shield on your MULT slot"],
	["charge_guard", SuffixEffect.Kind.CHARGE_GUARD, "charge_orb", "", [0, 1], T_STAGED, 1, "when a Charge orb's die rerolls, a Shield goes on the slot it lands on"],
	# owner 12-31 19:07: Ignite's suffixes
	["ignite_head_start", SuffixEffect.Kind.IGNITE_HEAD_START, "ignite", "", [0, 1, 2, 3], 0, 3, "the fight's Ignite count starts {value} higher"],
	["ignite_guard", SuffixEffect.Kind.IGNITE_GUARD, "ignite", "", [0, 1], T_STAGED, 1, "an Ignite that lands on a monster slot whose monster die holds a token puts a Shield on a random slot of yours"],
	["res_ward", SuffixEffect.Kind.RES_WARD, "resonance_dice", "", [0, 1], T_STAGED, 1, "each Resonance pair that detonates puts a Shield on a random other slot"],   # owner 12-31: Resonance's Shield access
	["vol_lucky", SuffixEffect.Kind.VOL_LUCKY, "volatility", "", [0, 1, 2], T_STAGED, 2, "when you commit penetrating, {where} gets Lucky"],
	["vuln_mark", SuffixEffect.Kind.VULN_PAIR, "vuln", "", [0, 1, 2, 3], T_STAGED, 3, "with two or more Vulns on the monster, your MULT slot gets a Mark +{value}"],
	["punc_stability", SuffixEffect.Kind.PUNC_BRACE, "puncture", "", [0, 1], T_STAGED, 1, "with a Puncture on the monster, your MULT slot gets Stability"],
	["charge_anchor", SuffixEffect.Kind.CHARGE_ANCHOR, "charge_orb", "", [0, 1], T_STAGED, 1, "if a Charge orb's die did not move this turn, its slot gets a Mark (1d4); the orb adds the Mark to its damage"],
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
		if row[0] not in OFFERED_SUFFIX_LIST:
			continue
		var suffix := _suffix(row[0], row[1], row[2], row[3], row[4], row[5], row[7])
		if _hybrid_unlocked(suffix):
			_offer_tiered(out, held, suffix, row[6])
	for row in STABLE_ANTI:
		if row[0] not in OFFERED_SUFFIX_LIST:
			continue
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
		_offer_generators(out)
	return out


# A token family shows three generator cards until its generator is held, then upgrades, suffixes and other triggers (owner 12-31); a dice or stat family shows 3 of its mods.
# A family that runs dry shows fewer cards; empty slots are never filled from another family.
## The boon offer for a room's family ({effect, tier}), generator first.
static func family_offer(family: Glyph, held: Callable) -> Array:
	var card_list : Array = eligible(held, false).filter(func(offer): return in_family(offer.effect, family))
	RunState.shuffle_with(card_list, RunState.stream("offer"))
	var token_family : bool = _family_id(family) in ENEMY_FAMILIES + PLAYER_FAMILIES
	if not token_family:
		return card_list.slice(0, 3)
	# Owner 12-31: token not held = three generators; held = upgrades, then the family's suffixes, then other triggers of the same tier.
	var generator_card_list : Array = _generator_card_list(family)
	var held_generator : GeneratorEffect = null
	var held_tier : int = 1
	for grant in RunState.granted_list:
		if grant.effect is GeneratorEffect and _family_id(grant.effect.glyph) == _family_id(family):
			held_generator = grant.effect
			held_tier = grant.tier
	if held_generator == null:
		return generator_card_list.slice(0, 3)
	var upgrade_count : int = (1 if held_tier < held_generator.max_tier() else 0) + (0 if held_generator.eased else 1)
	return (generator_card_list.slice(0, upgrade_count) + card_list + generator_card_list.slice(upgrade_count)).slice(0, 3)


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


# One generator per token: every card here replaces the held one when granted (RunState.grant).
# Not held: three different triggers. Held: the pips upgrade, the ease upgrade, then other triggers of the token's rate tier fill up to three.
# A changed trigger keeps the held pips tier, ease and target.
# Triggers are compared by their wording, because several eased triggers fire on the same moves.
## Up to three generator cards ({effect, tier}) for a token family.
static func _generator_card_list(family: Glyph) -> Array:
	var family_id : String = _family_id(family)
	var held_generator : GeneratorEffect = null
	var card_tier : int = 1
	for grant in RunState.granted_list:
		if grant.effect is GeneratorEffect and _family_id(grant.effect.glyph) == family_id:
			held_generator = grant.effect
			card_tier = grant.tier
	var out : Array = []
	var phrase_list : Array[String] = []
	if held_generator:
		phrase_list.append(held_generator._trigger_phrase())
		if card_tier < held_generator.max_tier():
			out.append({"effect": held_generator, "tier": card_tier + 1})
		if not held_generator.eased:
			var ease_option_list : Array = []
			for option in _trigger_options(family_id, true):
				var same_trigger : bool = option.slice(0, 3) == [held_generator.trigger, held_generator.key_by, held_generator.key_value]
				if same_trigger and (TRIGGER_RATE[family_id] == 33 or option[3] == held_generator.key_value_b):
					ease_option_list.append(option)
			var ease_option : Array = RunState.pick_from(ease_option_list, RunState.stream("offer"))
			out.append({"effect": _random_generator(family_id, ease_option, held_generator, true), "tier": card_tier})
	var eased : bool = held_generator != null and held_generator.eased
	var option_list : Array = _trigger_options(family_id, eased)
	RunState.shuffle_with(option_list, RunState.stream("offer"))
	for option in option_list:
		if out.size() >= 3:
			break
		var generator : GeneratorEffect = _random_generator(family_id, option, held_generator, eased)
		var phrase : String = generator._trigger_phrase()
		if phrase in phrase_list:
			continue
		phrase_list.append(phrase)
		out.append({"effect": generator, "tier": card_tier})
	return out


## Adds a tiered boon at held tier + 1 unless it is at its cap.
static func _offer_tiered(out: Array, held: Callable, effect: Effect, cap: int) -> void:
	var held_entry = held.call(effect.id)
	var next : int = (held_entry.tier if held_entry else 0) + 1
	if next <= cap:
		out.append({"effect": effect, "tier": next})


## The passive none carrying the reason it stands in for a mod (owner 12-31).
static func _none(reason: String) -> Effect:
	var e : Effect = NONE_EFFECT.new()
	e.id = "none"
	e.description = "None: %s" % reason
	return e


## The ids of a token family's offered suffixes.
static func family_suffix_id_list(family_id: String) -> Array[String]:
	var out : Array[String] = []
	for row in SUFFIXES:
		if row[0] in OFFERED_SUFFIX_LIST and row[2] == family_id:
			out.append(row[0])
	return out


# Owner 12-31: gear points into the catalog. A retired row (left OFFERED_SUFFIX_LIST) or an unknown id gives none.
## Builds a suffix from its id, or none with the reason.
static func suffix_from_id(suffix_id: String) -> Effect:
	if suffix_id == "":
		return _none("no suffix")
	for row in SUFFIXES:
		if row[0] == suffix_id:
			if suffix_id not in OFFERED_SUFFIX_LIST:
				return _none("suffix %s retired" % suffix_id)
			return _suffix(row[0], row[1], row[2], row[3], row[4], row[5], row[7])
	return _none("suffix %s not found" % suffix_id)


# The id is read as chunks: family, cue, key_by, key_value, key_value_b, target. Each chunk is checked on its own against the catalog,
# not "is this trigger in this family's rate tier", so a piece made to order keeps working (owner 12-31: one missing chunk makes the whole generator none).
# A cue is live while some family's options use it (plain or eased); a retired cue stays in the enum, so it reads "retired", not "not found".
## Builds a generator from its id and ease, or none naming the chunk that failed.
static func generator_from_id(generator_id: String, eased: bool) -> Effect:
	if not generator_id.begins_with("gen_"):
		return _none("generator id %s unreadable" % generator_id)
	var rest : String = generator_id.substr(4)
	var family : String = ""
	for family_id in ENEMY_FAMILIES + PLAYER_FAMILIES:
		if rest.begins_with(family_id + "_") and family_id.length() > family.length():
			family = family_id
	if family == "":
		return _none("no generator family in %s" % generator_id)
	rest = rest.substr(family.length() + 1)
	var cue : int = -1
	var cue_name : String = ""
	for key in GeneratorEffect.Cue.keys():
		var lower : String = key.to_lower()
		if rest.begins_with(lower + "_") and lower.length() > cue_name.length():
			cue_name = lower
			cue = GeneratorEffect.Cue[key]
	if cue == -1:
		return _none("cue in %s not found" % generator_id)
	if cue not in _live_cue_list():
		return _none("cue %s retired" % cue_name)
	var number_list : PackedStringArray = rest.substr(cue_name.length() + 1).split("_")
	if number_list.size() != 4 or not Array(number_list).all(func(n): return n.is_valid_int()):
		return _none("keys or target in %s unreadable" % generator_id)
	var key_by : int = number_list[0].to_int()
	var key_value : int = number_list[1].to_int()
	var key_value_b : int = number_list[2].to_int()
	var target : int = number_list[3].to_int()
	if key_by < 0 or key_by >= GeneratorEffect.KeyBy.size():
		return _none("key_by %d not found" % key_by)
	if key_value < 0 or key_value > 2 or key_value_b < 0 or key_value_b > 2:
		return _none("key %d / %d out of range" % [key_value, key_value_b])
	if target < 0 or target >= GeneratorEffect.Target.size():
		return _none("target %d not found" % target)
	var g : GeneratorEffect = _random_generator(family, [cue, key_by, key_value, key_value_b], null, eased, RandomNumberGenerator.new())
	g.target_t1 = target as GeneratorEffect.Target
	g.id = generator_id
	return g


## Every cue some family's trigger options use, plain or eased.
static func _live_cue_list() -> Array:
	var out : Array = []
	for family_id in ENEMY_FAMILIES + PLAYER_FAMILIES:
		for eased in [false, true]:
			for option in _trigger_options(family_id, eased):
				if option[0] not in out:
					out.append(option[0])
	return out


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


## Adds one generator card per token, drawn from the cards its family room would show.
static func _offer_generators(out: Array) -> void:
	for family in ENEMY_FAMILIES + PLAYER_FAMILIES:
		var card = RunState.pick_from(_generator_card_list(G[family]), RunState.stream("offer"))
		if card:
			out.append(card)


# A token rolls only the triggers of its rate tier (rates for a player choosing uniformly among the 9 moves; tiers owner 12-30).
# 33%: a colour in the token's slot. 22%: the keyed swaps. 11%: one exact move.
const TRIGGER_RATE : Dictionary = {
	"vuln": 33, "puncture": 33, "charge_orb": 33,
	"resonance_dice": 22, "ignite": 22,
	"volatility": 11,
}
## the slot each 33% token reads (0 = BASE, 1 = MULT, 2 = ANTI)
const RATE_33_SLOT : Dictionary = {"vuln": 0, "puncture": 1, "charge_orb": 2}


# Eased 33% options carry a second colour in key_value_b, one option per extra colour; the other tiers' options are the same eased or not.
# Volatility's exact moves are only the colour swaps that include Blue.
## A token's trigger options as [cue, key_by, key_value, key_value_b], each weighing the same.
static func _trigger_options(family_id: String, eased: bool = false) -> Array:
	var C := GeneratorEffect.Cue
	var K := GeneratorEffect.KeyBy
	var out : Array = []
	match TRIGGER_RATE.get(family_id, 22):
		33:
			for colour in 3:
				var cue : int = [[C.ATTACK_FIRE, C.ATTACK_LIGHTNING, C.ATTACK_COLD][colour], C.MULT_COLOR, [C.BLOCKING, C.EVADING, C.PENETRATING][colour]][RATE_33_SLOT[family_id]]   # owner 12-31: ANTI cards read block / evade / penetrate
				for extra_colour in ([(colour + 1) % 3, (colour + 2) % 3] if eased else [0]):
					out.append([cue, K.COLOR, colour, extra_colour])
		22:   # owner 12-22: picked colour, starting slot, landing slot (3 each); displaced colour and rotate are cut
			for value in 3:
				out.append([C.SWAP, K.COLOR, value, 0])
				out.append([C.SWAP, K.SLOT, value, 0])
				out.append([C.SWAPPED, K.SLOT, value, 0])
		11 when family_id == "volatility":
			var blue : int = Rollables.Element.BLUE
			for other in [Rollables.Element.RED, Rollables.Element.GREEN]:
				out.append([C.SWAP_COLOR_PAIR, K.COLOR, blue, other])
				out.append([C.SWAP_COLOR_PAIR, K.COLOR, other, blue])
		11:
			for cue in [C.PASS, C.ROTATE_RIGHT, C.ROTATE_LEFT]:
				out.append([cue, K.NONE, 0, 0])
			for cue in [C.SWAP_COLOR_PAIR, C.SWAP_SLOT_PAIR]:
				for picked in 3:
					for dropped in 3:
						if picked != dropped:
							out.append([cue, K.COLOR if cue == C.SWAP_COLOR_PAIR else K.SLOT, picked, dropped])
	return out


# family_id "" = any token; an empty option = a random trigger of the token's rate tier.
# With a held generator, the new one keeps its target.
## Builds one generator: a token, a trigger option and a target.
static func _random_generator(family_id: String = "", option: Array = [], held_generator: GeneratorEffect = null, eased: bool = false, rng: RandomNumberGenerator = null) -> GeneratorEffect:
	var g := GeneratorEffect.new()
	var source : RandomNumberGenerator = rng if rng else RunState.stream("offer")   # the test gear stash draws on its own rng
	var family : String = family_id if family_id != "" else RunState.pick_from(ENEMY_FAMILIES + PLAYER_FAMILIES, source)
	if option.is_empty():
		option = RunState.pick_from(_trigger_options(family), source)
	g.trigger = option[0]
	g.key_by = option[1]
	g.key_value = option[2]
	g.key_value_b = option[3]
	g.eased = eased
	var enemy : bool = family in ENEMY_FAMILIES
	g.glyph = G[family]
	g.slot_glyph = G["resonance_slot"] if family == "resonance_dice" else G[family]
	g.enemy = enemy
	var T := GeneratorEffect.Target
	if held_generator:
		g.target_t1 = held_generator.target_t1
	elif family == "ignite":
		g.target_t1 = T.RANDOM_MONSTER_SLOT   # owner 12-31: a monster slot token on a random monster slot
	elif enemy:
		g.target_t1 = RunState.pick_from([T.RANDOM_CHIP, T.EMPTY_CHIP], source)   # owner 12-17: t1 never aims at a cell holding a token
	elif family in ["resonance_dice", "charge_orb"]:
		g.target_t1 = T.RANDOM_DIE   # owner 12-27: Resonance places the dice token only (ResonanceEffect makes the slot copy); Charge orb is a die token (inbox 12-30)
	else:
		g.target_t1 = RunState.pick_from([T.RANDOM_SLOT, T.EMPTY_SLOT], source)   # owner 12-26: Shield lands on slots only
	g.trigger_list = GeneratorEffect.trigger_bits(g.trigger)
	g.id = "gen_%s_%s_%d_%d_%d_%d" % [family, GeneratorEffect.Cue.keys()[g.trigger].to_lower(), g.key_by, g.key_value, g.key_value_b, g.target_t1]
	g.description = "token generator"
	return g

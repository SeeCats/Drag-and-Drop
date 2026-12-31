extends Effect
class_name SuffixEffect

# One template for the token suffixes (launch roster 12-08): `kind` picks the rule, value_list[tier] is its number.
# Suffixes run after the family interpreters (the base kit is granted first), so they scale what the interpreters recorded.

enum Kind {
	IGNITE_TEMPO, FIRE_FLOOD, MARKED_IGNITE, IGNITE_BACKLASH, IGNITE_OVER_VULN,
	VOL_FLOOR, VOL_FINISHER, LUCKY_VOLATILITY, STABLE_VOLATILITY, COLD_FRONT,
	RES_ECHO, RES_SPREAD, RES_CLASH, RES_ROTATION, RESONANT_FLARE, CHARGED_BASE,
	PARTING_GIFT,
	STABLE_FLOOR, STABLE_ANTI,
	SHIELD_PIERCE, SHIELD_WALL, SHIELD_DISCHARGE, SHIELD_REFLECT, SHIELD_OVER_MARK,
	VULN_WEIGHT, VULN_COMPOUND, VULN_CONVERGENCE, VULN_EXPOSURE, VULN_BURN, VULN_BULWARK,
	PUNC_STACK, PUNC_WITH_VULN, PUNC_OVER_VULN, PUNC_TEMPO, PUNC_ECHO, PUNC_TEMPER,
	AM_FOCUS, AM_COMPOUND, AM_BULWARK, AM_SIPHON, AM_AEGIS,
	MARK_PAIR, SWAP_GROWS_MARK,
	RES_CLONE, VOL_LUCKY, VULN_PAIR, PUNC_BRACE, CHARGE_ANCHOR,
	RES_WARD,
	VOL_GUARD, VULN_GUARD, PUNC_GUARD, CHARGE_GUARD, IGNITE_HEAD_START, IGNITE_GUARD,
}
## the kinds that place slot tokens on the STAGED_WRITES step (owner suffix ideas 12-30, built 12-31)
const STAGING_KINDS : Array[Kind] = [Kind.RES_CLONE, Kind.VOL_LUCKY, Kind.VULN_PAIR, Kind.PUNC_BRACE, Kind.CHARGE_ANCHOR, Kind.RES_WARD, Kind.VOL_GUARD, Kind.VULN_GUARD, Kind.PUNC_GUARD, Kind.CHARGE_GUARD, Kind.IGNITE_GUARD]
## card titles (owner 12-31); other suffixes show their id
const TITLE : Dictionary = {"res_clone": "Clone", "vol_lucky": "Lucky pop", "vuln_mark": "Vuln pair", "punc_stability": "Brace", "charge_anchor": "Anchor", "res_ward": "Resonant ward",
	"vol_guard": "Static guard", "vuln_guard": "Base guard", "punc_guard": "Mult guard", "charge_guard": "Orb guard", "ignite_head_start": "Head start", "ignite_guard": "Ignite guard"}

@export var kind : Kind = Kind.IGNITE_TEMPO
## the suffix's number per tier (index = tier; index 0 unused)
@export var value_list : Array[int] = [0, 1, 2, 3]
## the family this suffix reads (and a second one for hybrids / Resonance's slot form)
@export var glyph_a : Glyph
@export var glyph_b : Glyph
## STABLE_ANTI: the anti mode it reads (RED blocking, GREEN evading, BLUE penetrating)
@export var mode : int = -1

## COLD_FRONT: armed by a commit attacking with cold, spent on the next round's Volatility rolls
var _armed : bool = false


## The card title: the owner's name when it has one.
func title() -> String:
	return TITLE.get(id, super())


# Clone and Lucky pop change their target at tier 2, so {where} names it.
## Fills {value} with the tier's number and {where} with the tier's target.
func describe(described_tier: int) -> String:
	var where : String = ""
	match kind:
		Kind.RES_CLONE:
			where = "on a slot whose die holds a token, if there is one" if described_tier >= 2 else "on a random slot"   # owner 12-31: a Clone comes from a detonation
		Kind.VOL_LUCKY:
			where = "your ANTI slot" if described_tier >= 2 else "a random slot"
	return description.format({"value": value_list[clampi(described_tier, 0, value_list.size() - 1)], "where": where})


## The suffix's number at its held tier.
func _value() -> int:
	return value_list[clampi(tier, 0, value_list.size() - 1)]


## Routes the event to the suffix's rule.
func effect(event: GameEvent) -> bool:
	if kind in STAGING_KINDS:
		return _on_staged(event) if event.trigger == Effect.Trigger.STAGED_WRITES else false
	if event is CommitEvent:
		return _on_commit(event as CommitEvent)
	if event is ProjectPatternEvent:
		return _on_pattern(event as ProjectPatternEvent)
	if event is LedgerEvent:
		return _on_ledger(event as LedgerEvent)
	if event is TokenDeathEvent:
		return _on_death(event as TokenDeathEvent)
	if event is TokenRollEvent:
		return _on_token_roll(event as TokenRollEvent)
	if event is MonsterProjectEvent:
		return _on_monster_project(event as MonsterProjectEvent)
	if event is RollEvent:
		return _on_roll(event as RollEvent)
	return false


## Commit-time payouts and swap / rotate reactions.
func _on_commit(ev: CommitEvent) -> bool:
	var v : int = _value()
	var penetrating : bool = ev.anti_element() == Rollables.Element.BLUE
	if (kind == Kind.RES_SPREAD) == ev.followup:
		return false   # owner 12-23: Resonance spread stages a write on the placement pass; every other commit suffix reads the final board on the payout pass
	match kind:
		Kind.IGNITE_TEMPO:
			if penetrating and not ev.ignite_tick_list.is_empty():
				ev.add_payout("ignite", _sum(ev.ignite_tick_list) * v)
				return true
		Kind.FIRE_FLOOD:
			var count : int = ev.ignite_tick_list.size()
			if ev.attack_element() == Rollables.Element.RED and count > 0 and count < v:
				ev.add_payout("ignite", (v - count) * ev.red_min())
				return true
		Kind.MARKED_IGNITE:
			var red : DiceResource = ev.die_of(Rollables.Element.RED)
			if red and red.current_token.glyph == glyph_a and not ev.ignite_tick_list.is_empty():
				ev.add_payout("ignite", red.current_token.pips * ev.ignite_tick_list.size())
				return true
		Kind.RESONANT_FLARE:
			if not ev.detonation_list.is_empty() and not ev.ignite_tick_list.is_empty():
				ev.add_payout("ignite", _sum(ev.ignite_tick_list) * ev.detonation_list.size())
				return true
		Kind.RES_ECHO:
			if penetrating and not ev.detonation_list.is_empty():
				ev.add_payout("resonance_dice", _sum(ev.detonation_list) * v)
				return true
		Kind.VULN_BURN:
			var vulns : int = ev.count_glyph(TokenWrite.Row.MONSTER, glyph_a)
			if vulns > 0:
				ev.add_payout("vuln", vulns * ev.red_min())
				return true
		Kind.VOL_FINISHER:
			if penetrating:
				return false   # the interpreter already pops
			var pop : int = 0
			for i in ev.monster_token_list.size():
				var token : Token = ev.monster_token_list[i]
				if token.glyph == glyph_a:
					pop += token.pips * ev.blue_value() * token.bonus_mult
			if pop > 0 and pop >= ev.monster_hp:
				ev.add_payout("volatility", pop)
				if not ev.dry:
					for i in ev.monster_token_list.size():
						var token : Token = ev.monster_token_list[i]
						if token.glyph == glyph_a:
							token.expire()
				return true
		Kind.COLD_FRONT:
			if not ev.dry and ev.attack_element() == Rollables.Element.BLUE:
				_armed = true
				return true
		Kind.SWAP_GROWS_MARK:
			var moved : int = ev.action.get("to", -1) if ev.action.get("type") == "swap" else -1
			if moved >= 0 and ev.dice_list[moved].current_token.glyph == glyph_a and not ev.dry:
				ev.dice_list[moved].current_token.die_size += v
				return true
		Kind.RES_SPREAD:
			if ev.action.get("type") != "swap" or ev.dry:
				return false
			var moved_die : DiceResource = ev.dice_list[ev.action.to]
			if moved_die.current_token.glyph == glyph_a and RunState.keyed_rng([id, "spread"]).randi_range(1, 100) <= v:
				var write := TokenWrite.new()
				write.glyph = glyph_a
				write.row = TokenWrite.Row.DICE
				write.index = ev.action.from
				ev.token_write_list.append(write)
				return true
		Kind.RES_CLASH:
			if ev.action.get("type") != "swap":
				return false
			var a : Token = ev.dice_list[ev.action.to].current_token
			var b : Token = ev.dice_list[ev.action.from].current_token
			if a.glyph == glyph_a and b.glyph == glyph_a:
				var damage : int = (ev.green_max() + a.pips) + (ev.green_max() + b.pips)   # owner 12-21: each token deals its own instance, one detonation
				ev.detonation_list.append(damage)
				ev.add_payout("resonance_dice", damage)
				if not ev.dry:
					a.expire()
					b.expire()
				return true
		Kind.RES_ROTATION:
			if ev.action.get("type") != "rotate" or ev.count_glyph(TokenWrite.Row.SLOT, glyph_b) < 2:
				return false
			for token in ev.player_slot_token_list:
				if token.glyph == glyph_b:
					var damage : int = ev.green_max() + token.pips
					ev.detonation_list.append(damage)
					ev.add_payout("resonance_dice", damage)
					if not ev.dry:
						token.expire()
			return true
	return false


## Pattern-projection scalers (read the board, add to a player column).
func _on_pattern(ev: ProjectPatternEvent) -> bool:
	var v : int = _value()
	match kind:
		Kind.CHARGED_BASE:
			if ev.dice_list[0].element == Rollables.Element.GREEN:
				var count : int = ev.count_glyph(TokenWrite.Row.DICE, glyph_a) + ev.count_glyph(TokenWrite.Row.SLOT, glyph_b)
				ev.pattern[0] += v * count
				return count > 0
		Kind.STABLE_ANTI:
			if ev.player_has(glyph_a) and ev.anti_element() == mode:
				ev.pattern[2] += v
				return true
		Kind.VULN_WEIGHT:
			if ev.count_glyph(TokenWrite.Row.MONSTER, glyph_a) > 0:
				ev.pattern[0] += v
				return true
		Kind.VULN_CONVERGENCE:
			if ev.count_glyph(TokenWrite.Row.MONSTER, glyph_a) >= 2:
				var faces : Array = ev.face_value_list.duplicate()
				faces.sort()
				ev.pattern[0] += faces[clampi(tier - 1, 0, faces.size() - 1)]   # t1 lowest, t2 middle, t3 highest
				return true
		Kind.PUNC_TEMPO:
			if ev.count_glyph(TokenWrite.Row.MONSTER, glyph_a) > 0:
				ev.pattern[1] += v
				return true
		Kind.AM_BULWARK:
			var marks : int = ev.count_glyph(TokenWrite.Row.MONSTER, glyph_a)
			ev.pattern[2] += v * marks
			return marks > 0
		Kind.AM_SIPHON:
			var acted := false
			for i in ev.monster_token_list.size():
				if ev.monster_token_list[i].glyph == glyph_a and ev.player_slot_token_list[i].glyph == glyph_b:
					ev.pattern[i] += ev.monster_token_list[i].pips
					acted = true
			return acted
		Kind.MARK_PAIR:
			var acted := false
			for i in mini(ev.dice_list.size(), 3):
				var die_mark : Token = ev.dice_list[i].current_token
				var slot_mark : Token = ev.player_slot_token_list[i]
				if die_mark.glyph == glyph_a and slot_mark.glyph == glyph_a:
					ev.pattern[i] += die_mark.pips + slot_mark.pips   # the pair's value doubles
					acted = true
			return acted
	return false


## Ledger modifiers (shield, Vuln, Puncture).
func _on_ledger(ev: LedgerEvent) -> bool:
	var v : int = _value()
	match kind:
		Kind.SHIELD_PIERCE:
			if ev.anti_element() == Rollables.Element.BLUE and ev.wall > 0:
				ev.wall *= v
				return true
		Kind.SHIELD_DISCHARGE:
			ev.discharge_mult = v
			return true
		Kind.SHIELD_REFLECT:
			ev.reflect_percent = v
			return true
		Kind.VULN_EXPOSURE:
			for i in ev.monster_token_list.size():
				if ev.monster_token_list[i].glyph == glyph_a:
					ev.exposure.append(i)
			return not ev.exposure.is_empty()
		Kind.VULN_BULWARK:
			ev.bulwark = v
			return true
		Kind.PUNC_STACK:
			if ev.puncture_list.size() > 1:
				ev.puncture = _sum(ev.puncture_list)
				return true
		Kind.PUNC_WITH_VULN:
			if ev.puncture > 0 and ev.count_glyph(TokenWrite.Row.MONSTER, glyph_b) > 0:
				ev.puncture *= 2
				return true
		Kind.PUNC_ECHO:
			if ev.puncture > 0:
				ev.puncture_echo = v
				return true
		Kind.AM_AEGIS:
			var total : int = 0
			for token in ev.monster_token_list:
				if token.glyph == glyph_a:
					total += token.pips
			ev.shield += total * v
			return total > 0
	return false


# Overwrite rule (owner 11-12): change the incoming write or pay damage, never add a token.
## Reactions to a token being overwritten.
func _on_death(ev: TokenDeathEvent) -> bool:
	var new_glyph : Glyph = ev.write.glyph
	match kind:
		Kind.IGNITE_BACKLASH:
			if ev.old_glyph == glyph_a:
				ev.monster_damage += ev.red_min() + ev.old_pips
				return true
		Kind.IGNITE_OVER_VULN:
			if new_glyph == glyph_a and ev.old_glyph == glyph_b:
				ev.write.bonus_mult = 2
				return true
		Kind.PUNC_OVER_VULN:
			if new_glyph == glyph_a and ev.old_glyph == glyph_b:
				ev.write.bonus_mult = _value()
				return true
		Kind.VULN_COMPOUND, Kind.AM_COMPOUND:
			if new_glyph == glyph_a and ev.old_glyph == glyph_a:
				ev.write.bonus_pips += ev.old_pips
				return true
		Kind.SHIELD_OVER_MARK:
			if new_glyph == glyph_a and ev.old_glyph == glyph_b:
				ev.write.bonus_pips += ev.old_pips
				return true
		Kind.PARTING_GIFT:
			if ev.old_glyph == glyph_a:
				ev.write.lucky = true
				return true
	return false


## Round-start adjustments to die-valued tokens' rolls (Volatility).
func _on_token_roll(ev: TokenRollEvent) -> bool:
	var vols : Array = ev.entry_list.filter(func(e): return e.token.glyph == glyph_a)
	if vols.is_empty():
		return false
	match kind:
		Kind.VOL_FLOOR:
			if vols.size() >= 2:
				for e in vols:
					e.floor_raise += _value()
				return true
		Kind.LUCKY_VOLATILITY:
			if ev.player_has(glyph_b):
				for e in vols:
					e.extra_lucky += 1
				return true
		Kind.STABLE_VOLATILITY:
			if ev.player_has(glyph_b):
				for e in vols:
					e.keep_if_lower = true
				return true
		Kind.COLD_FRONT:
			if _armed:
				_armed = false
				for e in vols:
					e.extra_lucky += 1
				return true
	return false


## Monster-projection reactions (Anti mark focus).
func _on_monster_project(ev: MonsterProjectEvent) -> bool:
	if kind != Kind.AM_FOCUS:
		return false
	var chip : int = ev.anti_element()   # RED cuts BASE (0), GREEN cuts MULT (1), BLUE cuts ANTI (2)
	if chip < 0 or chip > 2 or ev.monster_token_list[chip].glyph != glyph_a:
		return false
	ev.chip_cut[chip] *= 2
	return true


# Raised minimums are an array op gated on token presence; applied to the fresh round-start roll.
## Round-start roll reactions: raised minimums (Stable floor, Shield wall) and Puncture temper's growth.
func _on_roll(ev: RollEvent) -> bool:
	if ev.dry:
		return false
	var v : int = _value()
	match kind:
		Kind.STABLE_FLOOR:
			return _raise_floor(ev, v, func(die): return die.current_token.glyph == glyph_a)
		Kind.SHIELD_WALL:
			if ev.count_glyph(TokenWrite.Row.DICE, glyph_a) + ev.count_glyph(TokenWrite.Row.SLOT, glyph_a) >= 3:
				return _raise_floor(ev, v, func(_die): return true)
		Kind.PUNC_TEMPER:
			if ev.first_round or CombatState._outcome.is_empty():
				return false
			var side : Dictionary = CombatState._outcome.player
			var punctures : Array = ev.monster_token_list.filter(func(t): return t.glyph == glyph_a)
			if punctures.is_empty():
				return false
			var landed : int = side.ledger.size() - side.extra_count
			if landed > v:   # "more than 8 / 7 / 6 times" (one trigger per landed hit; stack / echo not counted yet)
				for token in punctures:
					token.pips += 1
				return true
	return false


## Raises each matching die's fresh roll to at least its minimum + v.
func _raise_floor(ev: RollEvent, v: int, matches: Callable) -> bool:
	var acted := false
	for entry in ev.rerolled:
		var die : DiceResource = ev.dice_list[entry.slot]
		if not matches.call(die) or die.face_list.is_empty():
			continue
		var raised : int = maxi(die.current_value, die.face_list.min() + v)
		if raised != die.current_value:
			die.current_value = raised
			entry.new = raised
			acted = true
	return acted


## Sum of an int list.
func _sum(list: Array) -> int:
	var total : int = 0
	for x in list:
		total += x
	return total


# Runs on the STAGED_WRITES step, after every generator has staged, so a count reads the board this commit leaves (owner 12-23).
# Slot tokens placed here land before the gamble reroll and the payout pass, so Lucky / Stability cover this commit's reroll and a Mark counts this commit.
# Every draw is keyed, so the preview and the ghosts show the same spot.
## Places this suffix's slot token, or turns Resonance's slot copies into Clones.
func _on_staged(ev: GameEvent) -> bool:
	var v : int = _value()
	var commit_event := ev as CommitEvent
	if commit_event == null or commit_event.followup:
		return false
	if kind in [Kind.RES_CLONE, Kind.RES_WARD]:
		return _stage_resonance(ev)
	match kind:
		Kind.VOL_LUCKY:
			if ev.anti_element() != Rollables.Element.BLUE:
				return false
			var index : int = 2 if v >= 2 else RunState.keyed_rng([id]).randi_range(0, 2)
			_stage_slot(ev, BoonCatalog.G["lucky"], index, "SLOT_ANTI" if v >= 2 else "RANDOM_SLOT", v < 2)
			return true
		Kind.VULN_PAIR:
			if _monster_count_after(ev, glyph_a) < 2:
				return false
			var write : TokenWrite = _stage_slot(ev, BoonCatalog.G["mark"], 1, "SLOT_MULT", false)
			write.flat_value = true   # the tier sets the Mark: +1 / +2 / +3
			write.pips = v
			return true
		Kind.PUNC_BRACE:
			if _monster_count_after(ev, glyph_a) < 1:
				return false
			_stage_slot(ev, BoonCatalog.G["stability"], 1, "SLOT_MULT", false)
			return true
		Kind.VOL_GUARD:
			var k : int = 0
			for write in ev.token_write_list.duplicate():
				if write.glyph == glyph_a and write.row == TokenWrite.Row.MONSTER:
					_stage_slot(ev, BoonCatalog.G["shield"], RunState.keyed_rng([id, k]).randi_range(0, 2), "RANDOM_SLOT", true)
					k += 1
			return k > 0
		Kind.VULN_GUARD, Kind.PUNC_GUARD:
			var column : int = 0 if kind == Kind.VULN_GUARD else 1
			if commit_event.action.get("type") != "swap" or int(commit_event.action.to) != column:
				return false   # Design's reading: "BASE rerolls" = a swap whose picked die lands on BASE (the round-start roll is not a reroll)
			if _monster_count_after(ev, glyph_a) < 1:
				return false
			_stage_slot(ev, BoonCatalog.G["shield"], column, "SLOT_" + ["BASE", "MULT"][column], false)
			return true
		Kind.CHARGE_GUARD:
			if commit_event.action.get("type") != "swap":
				return false
			var column : int = int(commit_event.action.to)   # the picked die, which rerolls, stands here after the swap
			if _die_glyph_after(ev, column) != glyph_a:
				return false
			_stage_slot(ev, BoonCatalog.G["shield"], column, "ORB_SLOT", false)
			return true
		Kind.IGNITE_GUARD:
			var placed := false
			var k : int = 0
			for write in ev.token_write_list.duplicate():
				if write.glyph == glyph_a and write.row == TokenWrite.Row.MONSTER_SLOT and not _monster_die_after(ev, write.index).is_empty():
					_stage_slot(ev, BoonCatalog.G["shield"], RunState.keyed_rng([id, k]).randi_range(0, 2), "RANDOM_SLOT", true)
					placed = true
				k += 1
			return placed
		Kind.CHARGE_ANCHOR:
			var moved : Array = _moved_columns(commit_event.action)
			var placed := false
			for i in ev.dice_list.size():
				if i in moved or ev.dice_list[i].current_token.glyph != glyph_a:
					continue
				_stage_slot(ev, BoonCatalog.G["mark"], i, "ORB_SLOT", false)   # a 1d4 Mark, rolled when it lands
				placed = true
			return placed
	return false


# Owner 12-31: a rotate moves every die; a swap moves its two; a pass moves none.
## The columns whose die moved this commit.
func _moved_columns(action: Dictionary) -> Array:
	match action.get("type", "pass"):
		"rotate":
			return [0, 1, 2]
		"swap":
			return [action.from, action.to]
	return []


## The glyph a player die will carry once this commit's staged writes land.
func _die_glyph_after(ev: GameEvent, column: int) -> Glyph:
	var glyph : Glyph = ev.dice_list[column].current_token.glyph
	for write in ev.token_write_list:
		if write.row == TokenWrite.Row.DICE and write.index == column:
			glyph = write.glyph
	return glyph


## The glyph on a monster die once this commit's staged writes land (Token.NONE when empty), as a Token-like check.
func _monster_die_after(ev: GameEvent, index: int) -> Token:
	var token := Token.new()
	token.glyph = ev.monster_token_list[index].glyph
	for write in ev.token_write_list:
		if write.row == TokenWrite.Row.MONSTER and write.index == index:
			token.glyph = write.glyph
	return token


## How many tokens of a glyph the monster holds once this commit's staged writes land.
func _monster_count_after(ev: GameEvent, glyph: Glyph) -> int:
	var glyph_list : Array = ev.monster_token_list.map(func(t): return t.glyph)
	for write in ev.token_write_list:
		if write.row == TokenWrite.Row.MONSTER and write.index >= 0 and write.index < glyph_list.size():
			glyph_list[write.index] = write.glyph
	return glyph_list.count(glyph)


## Stages one slot token write and returns it.
func _stage_slot(ev: GameEvent, glyph: Glyph, index: int, rule: String, random: bool) -> TokenWrite:
	var write := TokenWrite.new()
	write.row = TokenWrite.Row.SLOT
	write.index = index
	write.glyph = glyph
	write.target_rule = rule
	write.random = random
	ev.token_write_list.append(write)
	return write


# Owner 12-31: each detonating pair makes one Clone (with Clone held) and one Shield (with Resonant ward held); the chain resolves in the same commit.
# Run once per commit by whichever of the two suffixes the host reaches first, on the placement pass, so the preview and the ghosts show the whole chain.
# A pair is known before the reroll: die tokens travel with their dice, and the damage reads Green's maximum, not its face.
# Clone: never on a detonating slot (its die's Resonance is used up there, or it would overwrite that copy) or another Clone; t2 prefers a slot whose die holds a token.
# A Clone under a Resonance die makes a new pair, which makes the next Clone. A Clone under a die with no token does nothing.
# Shields avoid detonating slots and each other; they are staged before the Clones, so a Clone landing on a Shield's slot replaces it (owner 12-31: Clone lands later).
## Stages the commit's Clones and Resonant ward Shields.
func _stage_resonance(ev: GameEvent) -> bool:
	if ev.has_meta("resonance_staged"):
		return false
	ev.set_meta("resonance_staged", true)
	var clone_suffix : SuffixEffect = _held_suffix(Kind.RES_CLONE)
	var ward_suffix : SuffixEffect = _held_suffix(Kind.RES_WARD)
	var die_glyph_list : Array = ev.dice_list.map(func(d): return d.current_token.glyph)
	var slot_glyph_list : Array = ev.player_slot_token_list.map(func(t): return t.glyph)
	for write in ev.token_write_list:
		if write.index < 0 or write.index > 2:
			continue
		if write.row == TokenWrite.Row.DICE:
			die_glyph_list[write.index] = write.glyph
		elif write.row == TokenWrite.Row.SLOT:
			slot_glyph_list[write.index] = write.glyph
	var copy_list : Array = [BoonCatalog.G["resonance_slot"], BoonCatalog.G["resonance_clone"]]
	var pair_list : Array = []
	for i in die_glyph_list.size():
		if die_glyph_list[i] == glyph_a and slot_glyph_list[i] in copy_list:
			pair_list.append(i)
	if pair_list.is_empty():
		return false
	var clone_cell_list : Array = []
	if clone_suffix:
		var k : int = 0
		while k < pair_list.size():
			var cells : Array = []
			for i in die_glyph_list.size():
				if i not in pair_list and i not in clone_cell_list:
					cells.append(i)
			if cells.is_empty():
				break
			if clone_suffix._value() >= 2:
				var tokened : Array = cells.filter(func(i): return die_glyph_list[i] != Token.NONE)
				if not tokened.is_empty():
					cells = tokened
			var cell : int = RunState.pick_from(cells, RunState.keyed_rng([clone_suffix.id, k]))
			clone_cell_list.append(cell)
			if die_glyph_list[cell] == glyph_a:
				pair_list.append(cell)   # the chain: a Resonance die on the new Clone detonates too
			k += 1
	if ward_suffix:
		var free : Array = []
		for i in die_glyph_list.size():
			if i not in pair_list:
				free.append(i)
		RunState.shuffle_with(free, RunState.keyed_rng([ward_suffix.id]))
		for i in mini(pair_list.size(), free.size()):
			_stage_slot(ev, BoonCatalog.G["shield"], free[i], "RANDOM_FREE_SLOT", free.size() > 1)
	for cell in clone_cell_list:
		_stage_slot(ev, BoonCatalog.G["resonance_clone"], cell, "CLONE_SLOT", true)
	return true


## The held suffix of a kind (granted from a room or from gear), or null.
static func _held_suffix(of_kind: Kind) -> SuffixEffect:
	for grant in RunState.granted_list:
		if grant.effect is SuffixEffect and (grant.effect as SuffixEffect).kind == of_kind:
			return grant.effect
	return null

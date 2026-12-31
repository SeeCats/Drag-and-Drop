extends Effect
class_name GeneratorEffect

# One token generator card: trigger × target × token. Triggers are tiered by token (tiers owner 12-30):
# Vuln reads the colour in BASE and Puncture the colour in MULT; Ignite / Resonance / Anti mark the keyed swaps; Volatility / Shield one exact move.
# No trigger or target reads a die value (owner 12-21), so every landing is known when the move is staged.
# Upgrades (owner 12-22, inbox 2026.12.22_20.34): tier = pips level (tier 1 base, up to tier 4); `eased` = the one-step ease upgrade
# (each trigger's eased form fires about twice as often). Target upgrades are not designed; it always places on target_t1.
# Retired cues (FIGHT_START, ROUND_TOP, MONSTER_EMPTY, BASE_HIGHEST, MULT_HIGHEST) and value targets stay in the enums so logged ids keep their numbers; nothing rolls them.

enum Cue {
	FIGHT_START, ROUND_TOP, MONSTER_EMPTY,
	SWAP, SWAPPED, ROTATE,
	BLOCKING, EVADING, PENETRATING,
	ATTACK_FIRE, ATTACK_LIGHTNING, ATTACK_COLD,
	BASE_HIGHEST, MULT_HIGHEST,
	PASS, ROTATE_RIGHT, ROTATE_LEFT, SWAP_COLOR_PAIR, SWAP_SLOT_PAIR, MULT_COLOR,
}
enum Target {
	RANDOM_POSITION, RANDOM_DIE, RANDOM_SLOT, OCCUPIED, EMPTY_DIE, EMPTY_SLOT,
	SLOT_BASE, SLOT_MULT, SLOT_ANTI, DIE_RED, DIE_GREEN, DIE_BLUE, LOWEST_DIE, HIGHEST_DIE, LOWEST_SLOT, HIGHEST_SLOT,
	RANDOM_CHIP, OCCUPIED_CHIP, EMPTY_CHIP, CHIP_BASE, CHIP_MULT, CHIP_ANTI,
	RANDOM_MONSTER_SLOT,   # owner 12-31: Ignite lands on a random monster slot
}
enum KeyBy { NONE, COLOR, SLOT }

## the token placed (its die form); slot_glyph = the slot form (Resonance), else the same family
@export var glyph : Glyph
@export var slot_glyph : Glyph
## enemy tokens go on the monster's chips (chip targets only); player tokens on the player's dice / slots
@export var enemy : bool = false
## what fires this generator
@export var trigger : Cue = Cue.FIGHT_START
## SWAP / SWAPPED only: keyed by the die's colour or the slot, or any swap
@export var key_by : KeyBy = KeyBy.NONE
@export var key_value : int = 0
## SWAP_COLOR_PAIR / SWAP_SLOT_PAIR: the drop side (the die colour or slot the picked die is dropped on); key_value is the picked side
## ATTACK_* / MULT_COLOR when eased: the second colour that also fires
@export var key_value_b : int = 0
## the ease upgrade: the trigger fires on its eased form (one step only)
@export var eased : bool = false
@export var target_t1 : Target = Target.RANDOM_POSITION
## retired 12-22 (upgrades are pips only); kept so older generator data still loads
@export var target_t2 : Target = Target.SLOT_BASE

const TRIGGER_TEXT : Dictionary = {
	Cue.FIGHT_START: "at fight start", Cue.ROUND_TOP: "when a die rolls its highest face",
	Cue.MONSTER_EMPTY: "at round start, if the monster has no tokens", Cue.SWAP: "when you swap",
	Cue.SWAPPED: "when you swap", Cue.ROTATE: "when you rotate",
	Cue.BLOCKING: "when you commit blocking", Cue.EVADING: "when you commit evading",
	Cue.PENETRATING: "when you commit penetrating", Cue.ATTACK_FIRE: "when you attack with fire",
	Cue.ATTACK_LIGHTNING: "when you attack with lightning", Cue.ATTACK_COLD: "when you attack with cold",
	Cue.BASE_HIGHEST: "when BASE holds your highest die", Cue.MULT_HIGHEST: "when MULT holds your highest die",
	Cue.PASS: "when you pass", Cue.ROTATE_RIGHT: "when you rotate right (›)", Cue.ROTATE_LEFT: "when you rotate left (‹)",
}
## pips added per tier (index = tier - 1), by token; the table's length is the token's highest tier.
## Volatility grows its die instead, two upgrades only (owner 12-25): 1d4 → 1d6 → 1d8.
const PIP_UPGRADE : Dictionary = {"resonance_dice": [0, 2, 4, 6], "volatility": [0, 2, 4]}
const PIP_UPGRADE_DEFAULT : Array[int] = [0, 1, 2, 3]
const TARGET_TEXT : Dictionary = {
	Target.RANDOM_POSITION: "a random die or slot", Target.RANDOM_DIE: "a random die", Target.RANDOM_SLOT: "a random slot",
	Target.OCCUPIED: "a die or slot that holds a token", Target.EMPTY_DIE: "an empty die", Target.EMPTY_SLOT: "an empty slot",
	Target.SLOT_BASE: "your BASE slot", Target.SLOT_MULT: "your MULT slot", Target.SLOT_ANTI: "your ANTI slot",
	Target.DIE_RED: "the Red die", Target.DIE_GREEN: "the Green die", Target.DIE_BLUE: "the Blue die",
	Target.LOWEST_DIE: "your lowest die", Target.HIGHEST_DIE: "your highest die",
	Target.LOWEST_SLOT: "the slot under your lowest die", Target.HIGHEST_SLOT: "the slot under your highest die",
	Target.RANDOM_CHIP: "a random monster spot", Target.OCCUPIED_CHIP: "a monster spot that holds a token",
	Target.EMPTY_CHIP: "an empty monster spot", Target.CHIP_BASE: "the monster's BASE",
	Target.CHIP_MULT: "the monster's MULT", Target.CHIP_ANTI: "the monster's ANTI",
	Target.RANDOM_MONSTER_SLOT: "a random monster slot",
}
const ELEMENT_WORD : Array[String] = ["Red", "Green", "Blue"]
const SLOT_WORD : Array[String] = ["BASE", "MULT", "ANTI"]
const ATTACK_WORD : Array[String] = ["fire", "lightning", "cold"]
const MODE_WORD : Array[String] = ["blocking", "evading", "penetrating"]


## "<Trigger>: place <token> on <target>" at the given tier, plus its pips upgrade.
func describe(described_tier: int) -> String:
	var phrase : String = _trigger_phrase()
	var text : String = "%s: place %s on %s" % [phrase[0].to_upper() + phrase.substr(1), _token_name(), TARGET_TEXT.get(target_t1, "")]
	var bonus : int = _pip_bonus(described_tier)
	if glyph.id == "lucky":
		text += " (best of %d)" % (2 + bonus)   # owner 12-22: Lucky reads "best of N"
	elif bonus > 0:
		text += " (1d%d)" % (glyph.die_size + bonus) if glyph.id == "volatility" else " (+%d pips)" % bonus
	return text


## The trigger in words (its eased form when eased).
func _trigger_phrase() -> String:
	if eased:
		return _eased_phrase()
	match trigger:
		Cue.SWAP, Cue.SWAPPED:
			return _swap_text() if key_by != KeyBy.NONE else TRIGGER_TEXT.get(trigger, "")
		Cue.SWAP_COLOR_PAIR:
			return "when you swap %s onto %s" % [ELEMENT_WORD[key_value], ELEMENT_WORD[key_value_b]]
		Cue.SWAP_SLOT_PAIR:
			return "when you swap %s onto %s" % [SLOT_WORD[key_value], SLOT_WORD[key_value_b]]
		Cue.MULT_COLOR:
			return "when %s is in MULT" % ELEMENT_WORD[key_value]   # placeholder verb (Design 12-22)
	return TRIGGER_TEXT.get(trigger, "")


## This token's highest generator tier (tier 1 + its pips upgrades).
func max_tier() -> int:
	return (PIP_UPGRADE.get(glyph.id, PIP_UPGRADE_DEFAULT) as Array).size()


## Pips (Volatility: die size) added at a tier.
func _pip_bonus(at_tier: int) -> int:
	var table : Array = PIP_UPGRADE.get(glyph.id, PIP_UPGRADE_DEFAULT)
	return table[clampi(at_tier - 1, 0, table.size() - 1)]


# Both dice move in a swap, so the text names the picked die (the first one chosen, which rerolls): SWAP keys where it came from or its colour, SWAPPED where it lands (owner 12-17).
## A keyed swap trigger in words: "when you pick the Red die to swap", "when your picked die lands on ANTI".
func _swap_text() -> String:
	if key_by == KeyBy.COLOR:
		return "when %s rerolls" % ELEMENT_WORD[key_value] if trigger == Cue.SWAP else "when your picked die lands on the %s die" % ELEMENT_WORD[key_value]   # owner 12-22: "reroll" = the swap's reroll
	return "when you swap out of %s" % SLOT_WORD[key_value] if trigger == Cue.SWAP else "when %s rerolls" % SLOT_WORD[key_value]


# Eased rates: 33% → 66% (one extra colour), 22% → 44%, 11% → 22% (pass / rotates → 33%).
# Pairs are always worded in the same order, so two cards with the same trigger read the same.
## The eased trigger in words.
func _eased_phrase() -> String:
	var colour : String = ELEMENT_WORD[key_value] if key_value < 3 else ""
	var first : int = mini(key_value, key_value_b)
	var second : int = maxi(key_value, key_value_b)
	match trigger:
		Cue.BLOCKING, Cue.EVADING, Cue.PENETRATING:
			return "when you commit %s or %s" % [MODE_WORD[first], MODE_WORD[second]]
		Cue.ATTACK_FIRE, Cue.ATTACK_LIGHTNING, Cue.ATTACK_COLD:
			return "when you attack with %s or %s" % [ATTACK_WORD[first], ATTACK_WORD[second]]
		Cue.MULT_COLOR:
			return "when %s or %s is in MULT" % [ELEMENT_WORD[first], ELEMENT_WORD[second]]
		Cue.SWAP, Cue.SWAPPED:
			return "when %s is in a swap" % colour if key_by == KeyBy.COLOR else "when a swap touches %s" % SLOT_WORD[key_value]
		Cue.SWAP_COLOR_PAIR:
			return "when you swap %s and %s, either way" % [ELEMENT_WORD[first], ELEMENT_WORD[second]]
		Cue.SWAP_SLOT_PAIR:
			return "when you swap between %s and %s, either way" % [SLOT_WORD[first], SLOT_WORD[second]]
		Cue.PASS, Cue.ROTATE_RIGHT, Cue.ROTATE_LEFT:
			return "when no die rerolls (pass or rotate)"
	return TRIGGER_TEXT.get(trigger, "")


## The colour an ANTI-mode or attack trigger names (blocking / fire = Red, evading / lightning = Green, penetrating / cold = Blue).
func _mode_colour() -> int:
	match trigger:
		Cue.BLOCKING, Cue.ATTACK_FIRE:
			return Rollables.Element.RED
		Cue.EVADING, Cue.ATTACK_LIGHTNING:
			return Rollables.Element.GREEN
	return Rollables.Element.BLUE


## The token's player-facing name ("Resonance", "Anti mark").
func _token_name() -> String:
	var token_name : String = glyph.id.replace("_dice", "").replace("_", " ")
	return token_name[0].to_upper() + token_name.substr(1)


## "<Token> generator" — the id is an internal combination key, never shown.
func title() -> String:
	return "%s generator" % glyph.id.replace("_dice", "").replace("_", " ").capitalize()


## The round-start triggers use the roll seam; everything else fires at commit.
static func trigger_bits(t: Cue) -> int:
	return 1 << Effect.Trigger.POST_ROLL if t in [Cue.FIGHT_START, Cue.ROUND_TOP, Cue.MONSTER_EMPTY] else 1 << Effect.Trigger.COMMIT


## Places one token per firing of the trigger.
func effect(event: GameEvent) -> bool:
	if event is CommitEvent and (event as CommitEvent).followup:
		return false   # owner 12-23: placements stage on the placement pass only
	var times : int = _fire_count(event)
	var target : Target = target_t1   # owner 12-22: upgrades are pips only; the aimed t2 target is retired
	var rng : RandomNumberGenerator = RunState.keyed_rng([id])   # owner 12-21: the preview and the commit draw the same spots
	var bonus : int = _pip_bonus(tier)
	for _i in times:
		var write : TokenWrite = _target_write(event, target, rng)
		if write:
			if glyph.id == "volatility":
				write.die_size_bonus += bonus
			else:
				write.pips += bonus
			event.token_write_list.append(write)
		else:
			event.fizzle_list.append({"source": id, "target": Target.keys()[target], "fizzled": true})
	return times > 0


## How many times the trigger fires for this event (0 = not at all).
func _fire_count(event: GameEvent) -> int:
	if event is RollEvent:
		var roll_event := event as RollEvent
		match trigger:
			Cue.FIGHT_START:
				return 1 if roll_event.first_round else 0
			Cue.MONSTER_EMPTY:
				return 1 if event.find_empty_list(TokenWrite.Row.MONSTER).size() == event.monster_token_list.size() else 0
			Cue.ROUND_TOP:
				var n : int = 0
				for entry in roll_event.rerolled:
					var die : DiceResource = event.dice_list[entry.slot]
					if entry.source == "base" and not die.face_list.is_empty() and entry.new == die.face_list.max():
						n += 1
				return n
		return 0
	var commit_event := event as CommitEvent
	if commit_event == null:
		return 0
	var action : Dictionary = commit_event.action
	if eased:
		return _eased_fire_count(event, action)
	match trigger:
		Cue.SWAP, Cue.SWAPPED:
			if action.get("type") != "swap":
				return 0
			# After the swap the moved die sits at "to" and the displaced one at "from".
			if key_by == KeyBy.COLOR:
				var now_at : int = action.to if trigger == Cue.SWAP else action.from
				return 1 if event.dice_list[now_at].element == key_value else 0
			if key_by == KeyBy.SLOT:
				var was_on : int = action.from if trigger == Cue.SWAP else action.to   # the moved die came from "from"; the displaced die sat on "to"
				return 1 if was_on == key_value else 0
			return 0   # swap triggers are always keyed (owner 12-10)
		Cue.ROTATE:
			return 1 if action.get("type") == "rotate" else 0
		Cue.PASS:
			return 1 if action.get("type", "pass") == "pass" else 0
		Cue.ROTATE_RIGHT, Cue.ROTATE_LEFT:
			if action.get("type") != "rotate":
				return 0
			return 1 if int(action.get("to", 0)) == (1 if trigger == Cue.ROTATE_RIGHT else 2) else 0   # "to" is the total shift: 1 = ›, 2 = ‹
		Cue.SWAP_COLOR_PAIR:
			if action.get("type") != "swap":
				return 0
			# After the swap the picked die sits at "to" and the die it was dropped on at "from".
			return 1 if event.dice_list[action.to].element == key_value and event.dice_list[action.from].element == key_value_b else 0
		Cue.SWAP_SLOT_PAIR:
			return 1 if action.get("type") == "swap" and action.from == key_value and action.to == key_value_b else 0
		Cue.MULT_COLOR:
			return 1 if event.dice_list[1].element == key_value else 0
		Cue.BLOCKING:
			return 1 if event.anti_element() == Rollables.Element.RED else 0
		Cue.EVADING:
			return 1 if event.anti_element() == Rollables.Element.GREEN else 0
		Cue.PENETRATING:
			return 1 if event.anti_element() == Rollables.Element.BLUE else 0
		Cue.ATTACK_FIRE:
			return 1 if event.attack_element() == Rollables.Element.RED else 0
		Cue.ATTACK_LIGHTNING:
			return 1 if event.attack_element() == Rollables.Element.GREEN else 0
		Cue.ATTACK_COLD:
			return 1 if event.attack_element() == Rollables.Element.BLUE else 0
		Cue.BASE_HIGHEST, Cue.MULT_HIGHEST:
			var column : int = 0 if trigger == Cue.BASE_HIGHEST else 1
			var top : int = 0
			for die in event.dice_list:
				top = maxi(top, die.current_value)
			return 1 if event.dice_list[column].current_value == top else 0
	return 0


# After a swap the picked die sits at "to" and the die it was dropped on at "from"; a slot is touched when it is either end.
## Whether the eased form of the trigger fires for this commit (1) or not (0).
func _eased_fire_count(event: GameEvent, action: Dictionary) -> int:
	var swap : bool = action.get("type") == "swap"
	match trigger:
		Cue.BLOCKING, Cue.EVADING, Cue.PENETRATING:
			return 1 if event.dice_list[2].element in [key_value, key_value_b] else 0
		Cue.ATTACK_FIRE, Cue.ATTACK_LIGHTNING, Cue.ATTACK_COLD:
			return 1 if event.dice_list[0].element in [key_value, key_value_b] else 0
		Cue.MULT_COLOR:
			return 1 if event.dice_list[1].element in [key_value, key_value_b] else 0
		Cue.SWAP, Cue.SWAPPED:
			if not swap:
				return 0
			if key_by == KeyBy.COLOR:
				return 1 if event.dice_list[action.to].element == key_value or event.dice_list[action.from].element == key_value else 0
			return 1 if action.from == key_value or action.to == key_value else 0
		Cue.SWAP_COLOR_PAIR:
			if not swap:
				return 0
			var pair : Array = [event.dice_list[action.to].element, event.dice_list[action.from].element]
			return 1 if key_value in pair and key_value_b in pair else 0
		Cue.SWAP_SLOT_PAIR:
			return 1 if swap and key_value in [action.from, action.to] and key_value_b in [action.from, action.to] else 0
		Cue.PASS, Cue.ROTATE_RIGHT, Cue.ROTATE_LEFT:
			return 1 if action.get("type", "pass") in ["pass", "rotate"] else 0
	return 0


## Builds the write for one placement, or null when the target has no valid cell.
func _target_write(event: GameEvent, target: Target, rng: RandomNumberGenerator) -> TokenWrite:
	var row : TokenWrite.Row = TokenWrite.Row.MONSTER
	var index : int = -1
	var choices : int = 1   # how many cells the rule could have picked; >1 means the spot was a roll
	match target:
		Target.RANDOM_CHIP:
			index = rng.randi_range(0, 2)
			choices = 3
		Target.OCCUPIED_CHIP:
			var cells : Array[int] = _occupied(event, TokenWrite.Row.MONSTER)
			choices = cells.size()
			index = _pick(cells, rng)
		Target.EMPTY_CHIP:
			var cells : Array[int] = event.find_empty_list(TokenWrite.Row.MONSTER)
			choices = cells.size()
			index = _pick(cells, rng)
		Target.CHIP_BASE, Target.CHIP_MULT, Target.CHIP_ANTI:
			index = target - Target.CHIP_BASE
		Target.RANDOM_MONSTER_SLOT:
			row = TokenWrite.Row.MONSTER_SLOT
			index = rng.randi_range(0, 2)
			choices = 3
		Target.RANDOM_POSITION:
			row = RunState.pick_from([TokenWrite.Row.DICE, TokenWrite.Row.SLOT], rng)
			index = rng.randi_range(0, 2)
			choices = 6
		Target.RANDOM_DIE:
			row = TokenWrite.Row.DICE
			index = rng.randi_range(0, 2)
			choices = 3
		Target.RANDOM_SLOT:
			row = TokenWrite.Row.SLOT
			index = rng.randi_range(0, 2)
			choices = 3
		Target.OCCUPIED:
			row = RunState.pick_from([TokenWrite.Row.DICE, TokenWrite.Row.SLOT], rng)
			var cells : Array[int] = _occupied(event, row)
			choices = 2 * cells.size()   # the row is a coin flip too
			index = _pick(cells, rng)
		Target.EMPTY_DIE:
			row = TokenWrite.Row.DICE
			var cells : Array[int] = event.find_empty_list(row)
			choices = cells.size()
			index = _pick(cells, rng)
		Target.EMPTY_SLOT:
			row = TokenWrite.Row.SLOT
			var cells : Array[int] = event.find_empty_list(row)
			choices = cells.size()
			index = _pick(cells, rng)
		Target.SLOT_BASE, Target.SLOT_MULT, Target.SLOT_ANTI:
			row = TokenWrite.Row.SLOT
			index = target - Target.SLOT_BASE
		Target.DIE_RED, Target.DIE_GREEN, Target.DIE_BLUE:
			row = TokenWrite.Row.DICE
			index = _column_of_element(event, target - Target.DIE_RED)
		Target.LOWEST_DIE, Target.HIGHEST_DIE, Target.LOWEST_SLOT, Target.HIGHEST_SLOT:
			row = TokenWrite.Row.DICE if target in [Target.LOWEST_DIE, Target.HIGHEST_DIE] else TokenWrite.Row.SLOT
			index = _ranked_column(event, target in [Target.HIGHEST_DIE, Target.HIGHEST_SLOT])
	if index < 0:
		return null
	var write := TokenWrite.new()
	write.row = row
	write.index = index
	write.glyph = slot_glyph if row == TokenWrite.Row.SLOT and slot_glyph else glyph
	write.target_text = TARGET_TEXT.get(target, "")   # the random cell above is rolled again at commit; previews show this text instead
	write.target_rule = Target.keys()[target]
	write.random = choices > 1
	return write


## Indices of a row's filled cells.
func _occupied(event: GameEvent, row: TokenWrite.Row) -> Array[int]:
	var out : Array[int] = []
	var empty : Array[int] = event.find_empty_list(row)
	for i in event.row_tokens(row).size():
		if i not in empty:
			out.append(i)
	return out


## A random entry drawn from the keyed rng, or -1 from an empty list.
func _pick(list: Array[int], rng: RandomNumberGenerator) -> int:
	return list[rng.randi_range(0, list.size() - 1)] if not list.is_empty() else -1


## The column the die of an element sits in, or -1.
func _column_of_element(event: GameEvent, element: int) -> int:
	for i in event.dice_list.size():
		if event.dice_list[i].element == element:
			return i
	return -1


## The column of the lowest or highest die.
func _ranked_column(event: GameEvent, highest: bool) -> int:
	var best : int = 0
	for i in event.dice_list.size():
		var v : int = event.dice_list[i].current_value
		if (highest and v > event.dice_list[best].current_value) or (not highest and v < event.dice_list[best].current_value):
			best = i
	return best

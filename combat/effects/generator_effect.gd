extends Effect
class_name GeneratorEffect

# One token generator card: trigger × target × token (launch roster; owner 12-10: every combination available).
# t1 places on its random target, t2 on its aimed target (both rolled when the card is made). t3 is not built yet.
# Every time the trigger fires it places one token; the roll seam / commit seam apply the writes.

enum Cue {
	FIGHT_START, ROUND_TOP, MONSTER_EMPTY,
	SWAP, SWAPPED, ROTATE,
	BLOCKING, EVADING, PENETRATING,
	ATTACK_FIRE, ATTACK_LIGHTNING, ATTACK_COLD,
	BASE_HIGHEST, MULT_HIGHEST,
}
enum Target {
	RANDOM_POSITION, RANDOM_DIE, RANDOM_SLOT, OCCUPIED, EMPTY_DIE, EMPTY_SLOT,
	SLOT_BASE, SLOT_MULT, SLOT_ANTI, DIE_RED, DIE_GREEN, DIE_BLUE, LOWEST_DIE, HIGHEST_DIE, LOWEST_SLOT, HIGHEST_SLOT,
	RANDOM_CHIP, OCCUPIED_CHIP, EMPTY_CHIP, CHIP_BASE, CHIP_MULT, CHIP_ANTI,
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
@export var target_t1 : Target = Target.RANDOM_POSITION
@export var target_t2 : Target = Target.SLOT_BASE

const TRIGGER_TEXT : Dictionary = {
	Cue.FIGHT_START: "at fight start", Cue.ROUND_TOP: "when a die rolls its highest face",
	Cue.MONSTER_EMPTY: "at round start, if the monster has no tokens", Cue.SWAP: "when you swap",
	Cue.SWAPPED: "when you swap", Cue.ROTATE: "when you rotate",
	Cue.BLOCKING: "when you commit blocking", Cue.EVADING: "when you commit evading",
	Cue.PENETRATING: "when you commit penetrating", Cue.ATTACK_FIRE: "when you attack with fire",
	Cue.ATTACK_LIGHTNING: "when you attack with lightning", Cue.ATTACK_COLD: "when you attack with cold",
	Cue.BASE_HIGHEST: "when BASE holds your highest die", Cue.MULT_HIGHEST: "when MULT holds your highest die",
}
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
}
const ELEMENT_WORD : Array[String] = ["Red", "Green", "Blue"]
const SLOT_WORD : Array[String] = ["BASE", "MULT", "ANTI"]


## "<Trigger>: place <token> on <target>" at the given tier.
func describe(described_tier: int) -> String:
	var phrase : String = _swap_text() if trigger in [Cue.SWAP, Cue.SWAPPED] and key_by != KeyBy.NONE else TRIGGER_TEXT.get(trigger, "")
	var target : Target = target_t2 if described_tier >= 2 else target_t1
	return "%s: place %s on %s" % [phrase[0].to_upper() + phrase.substr(1), _token_name(), TARGET_TEXT.get(target, "")]


# Both dice move in a swap, so the text names the picked die (the first one chosen, which rerolls): SWAP keys where it came from or its colour, SWAPPED where it lands (owner 12-17).
## A keyed swap trigger in words: "when you pick the Red die to swap", "when your picked die lands on ANTI".
func _swap_text() -> String:
	if key_by == KeyBy.COLOR:
		return "when you pick the %s die to swap" % ELEMENT_WORD[key_value] if trigger == Cue.SWAP else "when your picked die lands on the %s die" % ELEMENT_WORD[key_value]
	return "when you pick the die on %s to swap" % SLOT_WORD[key_value] if trigger == Cue.SWAP else "when your picked die lands on %s" % SLOT_WORD[key_value]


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
	var times : int = _fire_count(event)
	var target : Target = target_t2 if tier >= 2 else target_t1
	for _i in times:
		var write : TokenWrite = _target_write(event, target)
		if write:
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


## Builds the write for one placement, or null when the target has no valid cell.
func _target_write(event: GameEvent, target: Target) -> TokenWrite:
	var row : TokenWrite.Row = TokenWrite.Row.MONSTER
	var index : int = -1
	var choices : int = 1   # how many cells the rule could have picked; >1 means the spot was a roll
	match target:
		Target.RANDOM_CHIP:
			index = randi_range(0, 2)
			choices = 3
		Target.OCCUPIED_CHIP:
			var cells : Array[int] = _occupied(event, TokenWrite.Row.MONSTER)
			choices = cells.size()
			index = _pick(cells)
		Target.EMPTY_CHIP:
			var cells : Array[int] = event.find_empty_list(TokenWrite.Row.MONSTER)
			choices = cells.size()
			index = _pick(cells)
		Target.CHIP_BASE, Target.CHIP_MULT, Target.CHIP_ANTI:
			index = target - Target.CHIP_BASE
		Target.RANDOM_POSITION:
			row = [TokenWrite.Row.DICE, TokenWrite.Row.SLOT].pick_random()
			index = randi_range(0, 2)
			choices = 6
		Target.RANDOM_DIE:
			row = TokenWrite.Row.DICE
			index = randi_range(0, 2)
			choices = 3
		Target.RANDOM_SLOT:
			row = TokenWrite.Row.SLOT
			index = randi_range(0, 2)
			choices = 3
		Target.OCCUPIED:
			row = [TokenWrite.Row.DICE, TokenWrite.Row.SLOT].pick_random()
			var cells : Array[int] = _occupied(event, row)
			choices = 2 * cells.size()   # the row is a coin flip too
			index = _pick(cells)
		Target.EMPTY_DIE:
			row = TokenWrite.Row.DICE
			var cells : Array[int] = event.find_empty_list(row)
			choices = cells.size()
			index = _pick(cells)
		Target.EMPTY_SLOT:
			row = TokenWrite.Row.SLOT
			var cells : Array[int] = event.find_empty_list(row)
			choices = cells.size()
			index = _pick(cells)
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


## A random entry, or -1 from an empty list.
func _pick(list: Array[int]) -> int:
	return list.pick_random() if not list.is_empty() else -1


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

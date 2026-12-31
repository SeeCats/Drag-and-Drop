extends RefCounted
class_name GameEvent

# Transient dispatch envelope.
# Deliberately NOT a Resource — events are runtime instances, never authored data.
# Two laws: events are consumed during dispatch and never stored (log copies, not references); effects never hold references to events (RefCounted has no cycle collector).

var trigger : Effect.Trigger

## preview dispatch: effects must not touch their OWN state when set
var dry : bool = false  

## dispatcher-filled: one {relic, trigger} per effect that fired
var acted : Array = []   
## token placements requested by effects.
var token_write_list : Array[TokenWrite]= []
## generators that fired with no valid cell: {source, target, fizzled} (log only)
var fizzle_list : Array = []

## the player's slot_token_list for effects to read
var player_slot_token_list : Array[Token] = []
## the monster's token_list for effects to read
var monster_token_list : Array[Token] = []
## the monster's slot tokens (one round each; owner 12-31)
var monster_slot_token_list : Array[Token] = []

## the player's dice in column order, for effects to read; empty until the controller stamps them
var dice_list : Array[DiceResource] = []

# The event judges: a bit-test against the effect's trigger_list + whatever declared conditions this event type understands.
## Does this effect apply to this event?
func matches(effect: Effect) -> bool:
	return (effect.trigger_list & (1 << trigger)) != 0 and _conditions_pass(effect)


## Condition check hook; event subclasses override with their own fields.
func _conditions_pass(_effect: Effect) -> bool:
	return true

## runs through all 3 token list(dic)
## Indices of the empty cells in one board row.
func find_empty_list(row: TokenWrite.Row) -> Array[int]:
	var row_list : Array[Token]
	match row:
		TokenWrite.Row.DICE:
			row_list = []
			for die in dice_list:
				row_list.append(die.current_token)
		TokenWrite.Row.SLOT:
			row_list = player_slot_token_list
		TokenWrite.Row.MONSTER:
			row_list = monster_token_list
		TokenWrite.Row.MONSTER_SLOT:
			row_list = monster_slot_token_list
	var empty_list : Array[int] = []
	for i in row_list.size():
		if row_list[i].is_empty():
			empty_list.append(i)
	return empty_list


## One board row's tokens (dice row read off the dice).
func row_tokens(row: TokenWrite.Row) -> Array[Token]:
	var out : Array[Token] = []
	match row:
		TokenWrite.Row.DICE:
			for die in dice_list:
				out.append(die.current_token)
		TokenWrite.Row.SLOT:
			out.assign(player_slot_token_list)
		TokenWrite.Row.MONSTER:
			out.assign(monster_token_list)
		TokenWrite.Row.MONSTER_SLOT:
			out.assign(monster_slot_token_list)
	return out


## How many tokens of a family sit in a row.
func count_glyph(row: TokenWrite.Row, glyph: Glyph) -> int:
	var n : int = 0
	for token in row_tokens(row):
		if token.glyph == glyph:
			n += 1
	return n


## True when the family is anywhere on the player's board (dice or slots).
func player_has(glyph: Glyph) -> bool:
	return count_glyph(TokenWrite.Row.DICE, glyph) + count_glyph(TokenWrite.Row.SLOT, glyph) > 0


## The element of the die in the ANTI column: RED blocking, GREEN evading, BLUE penetrating; -1 with no dice.
func anti_element() -> int:
	return dice_list[2].element if dice_list.size() > 2 else -1


## The element of the die in the BASE column ("attacking with fire / lightning / cold"); -1 with no dice.
func attack_element() -> int:
	return dice_list[0].element if not dice_list.is_empty() else -1


## The player's die of an element, or null.
func die_of(element: int) -> DiceResource:
	for die in dice_list:
		if die.element == element:
			return die
	return null


## Red's minimum (the Ignite payload base); 0 without a Red die.
func red_min() -> int:
	var die : DiceResource = die_of(Rollables.Element.RED)
	return die.face_list.min() if die and not die.face_list.is_empty() else 0


## Green's maximum (the Resonance payload base); 0 without a Green die.
func green_max() -> int:
	var die : DiceResource = die_of(Rollables.Element.GREEN)
	return die.face_list.max() if die and not die.face_list.is_empty() else 0


## Blue's current face (the Volatility multiplier); 0 without a Blue die.
func blue_value() -> int:
	var die : DiceResource = die_of(Rollables.Element.BLUE)
	return die.current_value if die else 0

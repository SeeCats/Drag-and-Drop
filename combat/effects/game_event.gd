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

## the player's dice_token_list for effects to read 
var player_dice_token_list : Array[Token] = []
## the player's slot_token_list for effects to read 
var player_slot_token_list : Array[Token] = []
## the monster's token_list for effects to read
var monster_token_list : Array[Token] = []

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
			row_list = player_dice_token_list
		TokenWrite.Row.SLOT:
			row_list = player_slot_token_list
		TokenWrite.Row.MONSTER:
			row_list = monster_token_list
	var empty_list : Array[int] = []
	for i in row_list.size():
		if row_list[i].is_empty():
			empty_list.append(i)
	return empty_list

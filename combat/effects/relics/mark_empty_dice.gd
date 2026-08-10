extends Effect
## Marks an empty slot at the start of a round
class_name MarkEmptyToken

@export var mark_dice_size : int = 4

@export var row : TokenWrite.Row = TokenWrite.Row.DICE

## Requests a mark on a random dice token that is empty
func effect(event: GameEvent)-> bool:
	var open_list : Array[int] = event.find_empty_list(row)
	if open_list.is_empty():
		return false # there is no empty slot
	var write := TokenWrite.new()
	write.glyph = preload("res://combat/token/mark/mark.tres")
	write.pips = randi_range(1, mark_dice_size)
	write.row = row
	write.index = open_list.pick_random()
	event.token_write_list.append(write)
	return true

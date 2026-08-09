extends Effect
## Marks a dice at the start of a round
class_name MarkDice

## Requests a mark on the base_dice when the hand is rolled
func effect(event: GameEvent)->bool:
	var write := TokenWrite.new()
	write.glyph = preload("res://combat/token/mark/mark.tres")
	write.pips = randi_range(1,4)
	event.token_write_list.append(write)
	return true

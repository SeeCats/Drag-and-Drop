extends RollType
class_name RollTypeLucky

# Rolls like the default, then takes innate lucky chances, keeping the highest.
# Added lucky (tokens/mods) applies later at the roll seam through the same RollType.lucky_roll().

## how many innate lucky chances this dice gets
@export var lucky_count : int = 1


## rolls, then applies the innate lucky chances
func roll(face_list: Array[int], current: int) -> int:
	var result : int = super.roll(face_list, current)
	for _i in lucky_count:
		result = RollType.lucky_roll(face_list, result)
	return result

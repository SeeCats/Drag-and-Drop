extends Resource
class_name RollType

# The default behavior: an even random pick from the pool.
# Shared and stateless: many dice can reference one .tres — the pool and current face always arrive as arguments.

## every face this behavior could produce next
func possible_face_list(face_list: Array[int], _current: int) -> Array[int]:
	return face_list


## rolls the next face from the possibilities
func roll(face_list: Array[int], current: int) -> int:
	var possible : Array[int] = possible_face_list(face_list, current)
	if possible.is_empty():
		return current
	return possible.pick_random()


# The ONE implementation of the lucky operation; RollTypeLucky and the future token/mod lucky interpreter both call this.
## one lucky chance: samples the pool once, keeps the higher face
static func lucky_roll(face_list: Array[int], current: int) -> int:
	if face_list.is_empty():
		return current
	var candidate : int = face_list.pick_random()
	return candidate if candidate > current else current

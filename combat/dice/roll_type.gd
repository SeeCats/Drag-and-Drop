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
	return RunState.pick_from(possible, RunState.stream("dice"))


# The ONE sampling implementation; every lucky path draws through here.
## one raw draw from the pool
static func lucky_sample(face_list: Array[int], current: int) -> int:
	if face_list.is_empty():
		return current
	return RunState.pick_from(face_list, RunState.stream("dice"))


## one lucky chance: samples the pool once, keeps the higher face
static func lucky_roll(face_list: Array[int], current: int) -> int:
	return maxi(current, lucky_sample(face_list, current))

extends RollType
class_name RollCycle

# Deterministic: each roll steps to the next bigger face, wrapping from the biggest back to the smallest.

## the single next face in the cycle
func possible_face_list(face_list: Array[int], current: int) -> Array[int]:
	if face_list.is_empty():
		return []
	var bigger_list : Array[int] = face_list.filter(func(face): return face > current)
	if bigger_list.is_empty():
		return [face_list.min()]
	return [bigger_list.min()]

extends Resource
class_name DiceResource

# One dice's authored identity; runtime state (its current face) lives on the controller, not here.

## the element identity
@export var element : Rollables.Element = Rollables.Element.RED

## the faces this dice can roll
@export var face_list : Array[int] = [1, 2, 3, 4]   # the GDD §4 Base die; elements author their innate transform

## how this dice rolls; the default is an even random pick
@export var roll_type : RollType = RollType.new()

## granted at run boot (an innate Lucky rides here)
@export var innate_effect_list : Array[Effect] = []


## rolls the next face, given the current one
func roll(current: int) -> int:
	return roll_type.roll(face_list, current)


## every face this dice could roll next; previews fold this instead of assuming 1..6
func possible_face_list(current: int) -> Array[int]:
	return roll_type.possible_face_list(face_list, current)


## runtime: the face showing this round (run copies only, never the authored .tres)
var current_value : int = 1
## runtime: the token riding this dice (run copies only)
var current_token : Token = Token.new()


## Builds this dice's run copy with fresh runtime state.
func make_run_copy() -> DiceResource:
	var copy : DiceResource = duplicate(true)
	copy.current_token = Token.new()
	copy.current_value = face_list[0] if not face_list.is_empty() else 1
	return copy

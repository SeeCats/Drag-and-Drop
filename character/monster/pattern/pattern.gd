extends Resource
class_name Pattern

## a monster's dice colours by slot: BASE Red, MULT Green, ANTI Blue (owner 12-18: fixed for every monster)
const SLOT_COLOR_LIST : Array = [Rollables.Element.RED, Rollables.Element.GREEN, Rollables.Element.BLUE]

@export var base : int = 3
@export var mult : int = 4
## the monster's armor this round: it always cuts the player's BASE (owner 12-18)
@export var anti : int = 3
## tokens this pattern puts on the board when its round starts
@export var placement_list : Array[PatternPlacement] = []

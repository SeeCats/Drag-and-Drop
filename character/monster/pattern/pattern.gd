extends Resource
class_name Pattern

@export var base : int = 3
@export var base_color : Rollables.Element = Rollables.Element.GREEN
@export var mult : int = 4
@export var mult_color : Rollables.Element = Rollables.Element.BLUE
@export var anti : int = 3
@export var anti_color : Rollables.Element = Rollables.Element.RED
## tokens this pattern puts on the board when its round starts
@export var placement_list : Array[PatternPlacement] = []


## The three dice colours in column order (base, mult, anti).
func color_list() -> Array:
	return [base_color, mult_color, anti_color]

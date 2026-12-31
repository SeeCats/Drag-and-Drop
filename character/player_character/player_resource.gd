extends Resource
class_name PlayerResource

## run-start maximum HP
@export var max_hp : int = 20


## every gear piece the hunter owns (owner 12-31); saved in RunState.SAVE_PATH
@export var gear_stash : Array[Gear] = []
## the gear worn this run, taken from gear_stash: no slot type, at most MAX_GEAR pieces (owner 12-31)
@export var gear_list : Array[Gear] = []
const MAX_GEAR : int = 4

@export var red_dice : DiceResource
@export var green_dice : DiceResource
@export var blue_dice : DiceResource


## the 3 dice in column order
var dice_list : Array[DiceResource]:
	get: return [red_dice, green_dice, blue_dice]

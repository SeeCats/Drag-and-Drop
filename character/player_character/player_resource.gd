extends Resource
class_name PlayerResource

## run-start maximum HP
@export var max_hp : int = 20


@export var gear_slot_a : Gear
@export var gear_slot_b : Gear
@export var gear_slot_c : Gear
@export var gear_slot_d : Gear 

@export var red_dice : DiceResource
@export var green_dice : DiceResource
@export var blue_dice : DiceResource

@export var base_mods : Array[Effect]

## the 3 dice in column order
var dice_list : Array[DiceResource]:
	get: return [red_dice, green_dice, blue_dice]

## the 4 gear mounts in slot order
var gear_list : Array[Gear]:
	get: return [gear_slot_a, gear_slot_b, gear_slot_c, gear_slot_d]

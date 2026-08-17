extends Resource
class_name Gear

@export var gear_name : String = "Gear00"
enum Slot {A, B, C, D,}

## the slot this gear will go into
@export var slot : Slot = Slot.A
## the prefix effect of this gear
@export var prefix : Effect
## the suffix effect of this gear
@export var suffix : Effect

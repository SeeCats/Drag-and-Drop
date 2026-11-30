@tool
extends Control
class_name Girl

# One crew member: registered body + wing textures stacked at the same canvas rect
# (390x642 design units; the master's canvas IS the assembly). DUMB VIEW — the
# controller pushes body art, element hue, and the roll; this never reads game state.

@export var body_texture : Texture2D :
	set(value):
		body_texture = value
		if body:
			body.texture = value

## the element hue; tints the white wing art (the halo made solid)
@export var wing_color : Color = Color(1, 0, 1, 1) :
	set(value):
		wing_color = value
		if wing:
			wing.modulate = value

## the roll shown on the wing panel ("9", "4+", "?")
@export var roll : String = "" :
	set(value):
		roll = value
		if roll_label:
			roll_label.text = value

@onready var body : TextureRect = $BodyTex
## the instanced wing scene (its root IS the rig; modulate tints the whole wing)
@onready var wing : WingRig = $Wing
# Roll sits OUTSIDE the rig: the wing flaps behind it, the digit never shears.
@onready var roll_label : Label = $Roll


## Pushes the authored values once the children exist.
func _ready() -> void:
	body_texture = body_texture
	wing_color = wing_color
	roll = roll

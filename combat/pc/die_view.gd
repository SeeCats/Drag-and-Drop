@tool
extends Control
class_name DieView

# One die on screen: hand-drawn hex frame + operator-prefixed roll on its face + floating die-token.
# DUMB VIEW — the controller pushes texture/operator/value/token; the bob idles underneath.

@export var die_texture : Texture2D :
	set(value):
		die_texture = value
		if die_tex:
			die_tex.texture = value

## the role's operator glyph ("+", "×", "−") — rendered smaller than the value per ui-spec v3 §2
@export var operator : String = "+" :
	set(value):
		operator = value
		_refresh()

@export var value : String = "4" :
	set(value):
		value = value
		_refresh()

## die-token text floated top-right ("" hides it)
@export var token : String = "" :
	set(value):
		token = value
		if token_label:
			token_label.text = value
			token_label.visible = value != ""

@onready var die_tex : TextureRect = $Bob/DieTex
@onready var op_label : Label = $Bob/Face/Op
@onready var value_label : Label = $Bob/Face/Val
@onready var token_label : Label = $Bob/Token


## Pushes authored values once children exist.
func _ready() -> void:
	die_texture = die_texture
	operator = operator
	value = value
	token = token


## Pushes operator + value into their centered labels.
func _refresh() -> void:
	if op_label:
		op_label.text = operator
	if value_label:
		value_label.text = value

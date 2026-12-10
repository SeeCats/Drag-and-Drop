@tool
extends Control
class_name DieView

# One die on screen: hand-drawn hex frame + operator-prefixed roll on its face + floating die-token.
# DUMB VIEW — the controller pushes texture/operator/value/token/selection; the bob idles underneath.

signal pressed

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
	set(new_value):
		value = new_value
		_refresh()

## ring + glow colour for the selected state (the die's element hue)
@export var ring_color : Color = Color(1, 1, 1, 1) :
	set(value):
		ring_color = value
		_apply_ring()

@export var selected : bool = false :
	set(value):
		selected = value
		_apply_ring()

@onready var die_tex : TextureRect = $Bob/DieTex
@onready var op_label : Label = $Bob/Face/Op
@onready var value_label : Label = $Bob/Face/Val
@onready var token_icon : TokenIcon = $Bob/Token
@onready var ring : Panel = $Bob/Ring


## Pushes authored values once children exist.
func _ready() -> void:
	if ring:
		ring.add_theme_stylebox_override("panel", ring.get_theme_stylebox("panel").duplicate())
	die_texture = die_texture
	operator = operator
	value = value
	selected = selected


## Shows a board token on this die; an empty token hides the badge.
func set_token(token: Token) -> void:
	if token_icon == null:
		return
	token_icon.visible = token != null and not token.is_empty()
	if token_icon.visible:
		token_icon.apply_token(token)


## Clicks on the die emit pressed (the controller decides what a click means).
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		pressed.emit()
		accept_event()


## Pushes operator + value into their centered labels.
func _refresh() -> void:
	if op_label:
		op_label.text = operator
	if value_label:
		value_label.text = value


## Shows or hides the selection ring in the current ring colour.
func _apply_ring() -> void:
	if ring == null:
		return
	ring.visible = selected
	var box := ring.get_theme_stylebox("panel") as StyleBoxFlat
	if box:
		box.border_color = ring_color
		box.shadow_color = Color(ring_color, 0.53)

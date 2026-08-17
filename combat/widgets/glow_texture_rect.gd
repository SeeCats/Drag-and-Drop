@tool
extends TextureRect
class_name GlowTextureRect

# A TextureRect that draws a blurred, tinted copy of its own texture behind itself.
# Intended for the dice silhouettes: crisp figure on top, element-colored halo behind.
# The blur shader reads the texture's alpha, so art should be a shape on a transparent background.

const GLOW_SHADER := preload("res://combat/token/token_glow.gdshader")

## the halo tint; hosts push element neon here, white = untinted
@export var glow_color : Color = Color.WHITE :
	set(value):
		glow_color = value
		_apply_shader_parameter("glow_color", glow_color)

## halo brightness
@export var glow_strength : float = 0.8 :
	set(value):
		glow_strength = value
		_apply_shader_parameter("strength", glow_strength)

## blur radius
@export var glow_spread : float = 1.5 :
	set(value):
		glow_spread = value
		_apply_shader_parameter("spread", glow_spread)

## how far the halo copy extends past this rect on every side (px)
@export var glow_pad : float = 8.0 :
	set(value):
		glow_pad = value
		_sync_glow_rect()

var _glow : TextureRect


## Builds the blurred copy behind this rect.
func _ready() -> void:
	_glow = TextureRect.new()
	_glow.show_behind_parent = true
	_glow.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_glow.expand_mode = TextureRect.EXPAND_IGNORE_SIZE   # without this the copy's minimum size is the full texture size
	_glow.stretch_mode = stretch_mode
	_glow.flip_h = flip_h
	_glow.flip_v = flip_v
	_glow.texture = texture
	var glow_material := ShaderMaterial.new()
	glow_material.shader = GLOW_SHADER
	_glow.material = glow_material
	add_child(_glow, false, Node.INTERNAL_MODE_FRONT)
	_sync_glow_rect()
	_apply_shader_parameter("glow_color", glow_color)
	_apply_shader_parameter("strength", glow_strength)
	_apply_shader_parameter("spread", glow_spread)
	resized.connect(_sync_glow_rect)


## Call after changing this rect's texture so the halo copies it.
func refresh_glow_texture() -> void:
	if _glow:
		_glow.texture = texture


## Keeps the halo covering this rect plus the pad on every side.
func _sync_glow_rect() -> void:
	if _glow == null:
		return
	_glow.set_anchors_preset(Control.PRESET_FULL_RECT)
	_glow.offset_left = -glow_pad
	_glow.offset_top = -glow_pad
	_glow.offset_right = glow_pad
	_glow.offset_bottom = glow_pad


## Sets one uniform on the halo's material.
func _apply_shader_parameter(parameter: String, value) -> void:
	if _glow and _glow.material:
		_glow.material.set_shader_parameter(parameter, value)

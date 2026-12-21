@tool
extends RichLabel
class_name TokenIcon

# Dumb view for one token, rendered as one rich-text line: [img] glyph + ×N duration.
# Intensity does NOT render here (owner's StS-style ruling): what a token is WORTH is build-defined and displays on the build side, once — tokens only show the per-instance number, duration.
# The controller pushes data in; this never reads game state.
# Duration render rule: ≥1 shows "×N" (×1 included — owner's call); INFINITE and 0 show nothing (owner 12-17: tokens are permanent by default, so "∞" was noise).
# `pips` is DORMANT, kept pending Design's reconciliation with the crit draft's rolled-per-mark bonus dice; if that survives, pips returns as the rare exception display.

## duration sentinel: never expires (legal per the token law, e.g. boss self-marks)
const INFINITE : int = -1

# Digits fill only ~70% of a font's point size, so text is scaled up to stand as tall as the glyph.
## font point size per pixel of icon height — the one-band alignment dial
const TEXT_MATCH : float = 1.4

@export var glyph : Glyph :
	set(value):
		glyph = value
		_rebuild()

## the value flowing into a symbol glyph ("+" + 2 → "+2"); build-global under the intensity ruling, the controller pushes it; unused by texture glyphs
@export var pips : int = 0 :
	set(value):
		pips = value
		_rebuild()

## rounds left; shown as ×N when ≥ 1, hidden for INFINITE
@export var duration : int = 1 :
	set(value):
		duration = value
		_rebuild()

## glyph image height in px; width follows the art's aspect
@export var icon_size : int = 20 :
	set(value):
		icon_size = value
		_rebuild()

# How far the glow may spill past the content (px); the offscreen buffer is padded by this so the blur never clips.
const GLOW_PAD : int = 8

# The ownership channel: the halo says WHOSE token this is; the HOST pushes the hue (dumb view — never reads game state).
## the halo's color; hosts push their element/column neon here, white = unhosted
@export var glow_color : Color = Color.WHITE :
	set(value):
		glow_color = value
		_apply_glow_color()

@onready var _glow : TextureRect = get_node_or_null("Glow")
@onready var _glow_view : SubViewport = get_node_or_null("GlowView")
@onready var _source_label : RichTextLabel = get_node_or_null("GlowView/SourceLabel")


func _ready() -> void:
	if _glow and _glow.material:
		_glow.material = _glow.material.duplicate()   # materials are shared resources; each badge needs its own tint
	if _glow and _glow_view:
		_glow.texture = _glow_view.get_texture()      # the glow displays the blurred offscreen render
	resized.connect(_sync_glow_size)
	_sync_glow_size()
	_rebuild()
	_apply_glow_color()


## Keeps the offscreen buffer padded around the live content size so the blur never clips.
func _sync_glow_size() -> void:
	if _glow_view == null:
		return
	_glow_view.size = Vector2i(size) + Vector2i(GLOW_PAD * 2, GLOW_PAD * 2)
	if _source_label:
		_source_label.position = Vector2(GLOW_PAD, GLOW_PAD)
		_source_label.size = size


## Applies the pushed glow color to the shader.
func _apply_glow_color() -> void:
	if _glow and _glow.material:
		_glow.material.set_shader_parameter("glow_color", glow_color)


## Composes the BBCode line: tinted glyph (texture, or symbol text carrying the value) + ×N.
func _rebuild() -> void:
	if glyph == null or (glyph.texture == null and glyph.symbol == ""):
		text = ""
		if _source_label:
			_source_label.text = ""
		return
	# Foreground renders WHITE (owner ruling 2026-08-08): color on both glyph and glow was unreadable at badge size — the glyph is the hot filament, the glow carries the hue.
	var text_size : int = roundi(icon_size * TEXT_MATCH)
	var line : String
	if glyph.symbol != "":
		var value_text : String = str(pips) if pips != 0 else ""
		line = "%s%s" % [glyph.symbol, value_text]
	else:
		line = "[img height=%d]%s[/img]" % [icon_size, glyph.texture.resource_path]
		if glyph.die_size > 0 and pips != 0:
			line += str(pips)   # die-valued tokens (Mark, Anti mark, Volatility) show their current roll
	# One number per token: pips-channel families (mark's "+2") never also show their locked ×1 duration.
	if pips == 0 and duration >= 1:
		line += " ×%d" % duration
	text = "[center][font_size=%d]%s[/font_size][/center]" % [text_size, line]
	if _source_label:
		_source_label.text = text   # the offscreen twin renders the same line for the silhouette blur
	return

## Applies the token's glyph, pips, duration to the token_icon
func apply_token(token: Token) ->void:
	glyph = token.glyph
	pips = token.pips
	duration = token.duration
	tooltip_text = token.glyph.describe_token(token) if token.glyph else ""
	mouse_filter = Control.MOUSE_FILTER_STOP if tooltip_text != "" else Control.MOUSE_FILTER_IGNORE   # only a described token catches the mouse

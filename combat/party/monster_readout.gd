extends Control
class_name MonsterReadout

# One of the monster's three numbers on the Party screen (ui-spec Branch 6): caption, white number (red when cut), token subscript.
# Dumb view: the controller pushes caption, number and token. Local layout: caption row at y 0 (screen 164), number row at y 40 (screen 204).

const TOKEN_ICON := preload("res://combat/token/TokenIcon.tscn")
## how far above the ordinary token the incoming ghost sits, and how dim it is
const GHOST_RISE : float = 40.0
const GHOST_ALPHA : float = 0.4
## one station pitch
const WIDTH : float = 240.0
## number rows start this far below the caption's top
const NUMBER_TOP : float = 40.0
const NUMBER_HEIGHT : float = 72.0
## a number cut by the player's anti (ui-spec reduced colour)
const REDUCED := Color("cf6679")

var _caption : Label
var _number : RichTextLabel
var _token : TokenIcon
## the dimmed token about to land on this spot (owner 12-21)
var _incoming : TokenIcon
## the monster slot token (owner 12-31: Ignite) and its ghost, mirrored to the number's bottom-left
var _slot_token : TokenIcon
var _slot_incoming : TokenIcon


## Builds the caption, the number line and the token badge.
func _init() -> void:
	size = Vector2(WIDTH, NUMBER_TOP + NUMBER_HEIGHT)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_caption = Label.new()
	_caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	_caption.add_theme_font_size_override("font_size", 26)
	_caption.position = Vector2.ZERO
	_caption.size = Vector2(WIDTH, 32)
	_caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_caption)
	_number = RichTextLabel.new()
	_number.bbcode_enabled = true
	_number.scroll_active = false
	_number.autowrap_mode = TextServer.AUTOWRAP_OFF
	_number.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_number.add_theme_font_size_override("normal_font_size", 72)
	_number.position = Vector2(0, NUMBER_TOP)
	_number.size = Vector2(WIDTH, NUMBER_HEIGHT + 16)
	add_child(_number)
	_token = TOKEN_ICON.instantiate()
	add_child(_token)
	_token.position = Vector2(WIDTH / 2 + 44, NUMBER_TOP + NUMBER_HEIGHT - 28)   # subscript at the number's bottom-right
	_token.visible = false
	_incoming = TOKEN_ICON.instantiate()
	add_child(_incoming)
	_incoming.position = Vector2(WIDTH / 2 + 44, NUMBER_TOP + NUMBER_HEIGHT - 28 - GHOST_RISE)
	_incoming.modulate.a = GHOST_ALPHA
	_incoming.visible = false
	_slot_token = TOKEN_ICON.instantiate()
	add_child(_slot_token)
	_slot_token.position = Vector2(WIDTH / 2 - 44 - 40, NUMBER_TOP + NUMBER_HEIGHT - 28)   # mirrors the die token (icon about 40 px wide)
	_slot_token.visible = false
	_slot_incoming = TOKEN_ICON.instantiate()
	add_child(_slot_incoming)
	_slot_incoming.position = _slot_token.position - Vector2(0, GHOST_RISE)
	_slot_incoming.modulate.a = GHOST_ALPHA
	_slot_incoming.visible = false


## Sets the caption text and its slot colour.
func set_caption(text: String, color: Color) -> void:
	_caption.text = text
	_caption.add_theme_color_override("font_color", color)


## Shows the number in white, or red when the player's anti cut it.
func set_number(value_text: String, cut: bool) -> void:
	_number.text = "[center][color=%s]%s[/color][/center]" % [(REDUCED if cut else Color.WHITE).to_html(), value_text]


## Hover text on the number (the cut, "8 − 4"); "" removes it and lets the mouse pass through.
func set_number_tooltip(text: String) -> void:
	_number.tooltip_text = text
	_number.mouse_filter = Control.MOUSE_FILTER_PASS if text != "" else Control.MOUSE_FILTER_IGNORE

## Shows the token on this spot as a subscript; an empty token hides it.
func set_token(token: Token) -> void:
	_token.visible = token != null and not token.is_empty()
	if _token.visible:
		_token.apply_token(token)

## Shows the token about to land here, dimmed, just above the ordinary token; null hides it.
func set_incoming(token: Token, tip: String) -> void:
	_incoming.visible = token != null
	if _incoming.visible:
		_incoming.apply_token(token)
		_incoming.tooltip_text = tip
		_incoming.mouse_filter = Control.MOUSE_FILTER_STOP


## Shows the monster slot token at the number's bottom-left; an empty token hides it.
func set_slot_token(token: Token) -> void:
	_slot_token.visible = token != null and not token.is_empty()
	if _slot_token.visible:
		_slot_token.apply_token(token)


## Shows the monster slot token about to land, dimmed, above the slot token; null hides it.
func set_slot_incoming(token: Token, tip: String) -> void:
	_slot_incoming.visible = token != null
	if _slot_incoming.visible:
		_slot_incoming.apply_token(token)
		_slot_incoming.tooltip_text = tip
		_slot_incoming.mouse_filter = Control.MOUSE_FILTER_STOP

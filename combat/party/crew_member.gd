extends Control
class_name CrewMember

# One crew member on the Party screen (ui-spec Branch 6): the girl drawn for one die, her number above her, and her die token.
# Dumb view: the controller pushes station, number, colour, selection and token; this never reads game state.
# Local layout: the number row at the top (y 0), the floor at FLOOR_OFFSET; the controller places her top edge on the number row.

## a click anywhere on her number or figure (the controller decides what it means)
signal pressed

const TOKEN_ICON := preload("res://combat/token/TokenIcon.tscn")
## how far above the ordinary token the incoming ghost sits, and how dim it is
const GHOST_RISE : float = 40.0
const GHOST_ALPHA : float = 0.4
## one station pitch
const WIDTH : float = 240.0
## the number row (72px digits)
const NUMBER_HEIGHT : float = 72.0
## head-to-feet height of every figure (spec Branch 6: 340)
const FIGURE_HEIGHT : float = 340.0
## from the number row's top (y 204) to the floor (y 700)
const FLOOR_OFFSET : float = 496.0
## seconds she takes to walk to a new station
const MOVE_TIME : float = 0.25
## glow strength resting / selected
const GLOW_REST : float = 0.8
const GLOW_SELECTED : float = 1.8
## transparent margin (source units) kept around the figure box so the halo's blur has room at the edges
const ART_MARGIN : float = 24.0

var _figure : GlowTextureRect
var _number : RichTextLabel
var _token : TokenIcon
## the dimmed token about to land on this spot (owner 12-21)
var _incoming : TokenIcon
var _move_tween : Tween


## Builds the figure, the number line and the token badge.
func _init() -> void:
	size = Vector2(WIDTH, FLOOR_OFFSET)
	mouse_filter = Control.MOUSE_FILTER_STOP
	_figure = GlowTextureRect.new()
	_figure.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	_figure.stretch_mode = TextureRect.STRETCH_SCALE
	_figure.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_figure)
	_number = RichTextLabel.new()
	_number.bbcode_enabled = true
	_number.scroll_active = false
	_number.autowrap_mode = TextServer.AUTOWRAP_OFF
	_number.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_number.add_theme_font_size_override("normal_font_size", 72)
	_number.position = Vector2.ZERO
	_number.size = Vector2(WIDTH, NUMBER_HEIGHT + 16)
	add_child(_number)
	_token = TOKEN_ICON.instantiate()
	add_child(_token)
	_token.position = Vector2(WIDTH / 2 + 44, NUMBER_HEIGHT - 28)   # subscript at the number's bottom-right
	_token.visible = false
	_incoming = TOKEN_ICON.instantiate()
	add_child(_incoming)
	_incoming.position = Vector2(WIDTH / 2 + 44, NUMBER_HEIGHT - 28 - GHOST_RISE)
	_incoming.modulate.a = GHOST_ALPHA
	_incoming.visible = false


# figure_box and torso_x are in the source art's units (source_width wide), so a higher import scale needs no new numbers.
# The halo copy uses no pad (owner 12-21): a padded copy is stretched past the figure, which doubled thin line art. The crop keeps ART_MARGIN instead.
## Sets her art: crops the figure box (head top to feet) plus a margin, scales it to FIGURE_HEIGHT, stands it on the floor centred on her torso.
func configure(texture: Texture2D, source_width: float, figure_box: Rect2, torso_x: float, hue: Color) -> void:
	var unit : float = texture.get_width() / source_width
	var box : Rect2 = figure_box.grow(ART_MARGIN)
	var atlas := AtlasTexture.new()
	atlas.atlas = texture
	atlas.region = Rect2(box.position * unit, box.size * unit)
	_figure.texture = atlas
	_figure.glow_pad = 0.0
	_figure.refresh_glow_texture()
	var scale_factor : float = FIGURE_HEIGHT / figure_box.size.y
	_figure.size = box.size * scale_factor
	_figure.position = Vector2(WIDTH / 2 - (torso_x - box.position.x) * scale_factor, FLOOR_OFFSET - FIGURE_HEIGHT - ART_MARGIN * scale_factor)
	_figure.glow_color = hue
	_figure.glow_strength = GLOW_REST


## Shows her number: a 40px sign then the value, in one colour (her element's, or red when cut).
func set_number(operator_text: String, value_text: String, color: Color) -> void:
	_number.text = "[center][color=%s][font_size=40]%s[/font_size]%s[/color][/center]" % [color.to_html(), operator_text, value_text]


## Hover text on the number (the cut, "8 − 4"); "" removes it and lets the mouse pass through.
func set_number_tooltip(text: String) -> void:
	_number.tooltip_text = text
	_number.mouse_filter = Control.MOUSE_FILTER_PASS if text != "" else Control.MOUSE_FILTER_IGNORE

## Hover text on her (figure and number): the cut line, if any, then her die's next-roll table (owner 12-23).
func set_faces_tooltip(text: String) -> void:
	tooltip_text = text


# Godot's default tooltip uses a proportional font, so spaced text drifts out of line; lines with tab-separated cells become a grid.
## Draws the hover: plain lines first, then the tab-separated rows as aligned, centred columns.
func _make_custom_tooltip(for_text: String) -> Object:
	var box := VBoxContainer.new()
	var row_list : Array[PackedStringArray] = []
	for line in for_text.split("\n"):
		if "\t" in line:
			row_list.append(line.split("\t"))
		elif line != "":
			var label := Label.new()
			label.text = line
			box.add_child(label)
	if not row_list.is_empty():
		var grid := GridContainer.new()
		grid.columns = row_list[0].size()
		grid.add_theme_constant_override("h_separation", 16)
		for row in row_list:
			for cell in row:
				var label := Label.new()
				label.text = cell
				label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
				label.custom_minimum_size.x = 40
				grid.add_child(label)
		box.add_child(grid)
	return box


## Stronger glow while she is the picked swap partner.
func set_selected(on: bool) -> void:
	_figure.glow_strength = GLOW_SELECTED if on else GLOW_REST


## Shows her die token as a subscript; an empty token hides it.
func set_token(token: Token) -> void:
	_token.visible = token != null and not token.is_empty()
	if _token.visible:
		_token.apply_token(token)


## Moves her to a station's left edge, walking there when animate is on.
func move_to(left_x: float, animate: bool) -> void:
	if is_equal_approx(position.x, left_x):
		return
	if _move_tween and _move_tween.is_valid():
		_move_tween.kill()
	if not animate:
		position.x = left_x
		return
	_move_tween = create_tween().set_trans(Tween.TRANS_QUAD).set_ease(Tween.EASE_OUT)
	_move_tween.tween_property(self, "position:x", left_x, MOVE_TIME)


## A left click on her emits pressed.
func _gui_input(event: InputEvent) -> void:
	if event is InputEventMouseButton and event.pressed and event.button_index == MOUSE_BUTTON_LEFT:
		pressed.emit()
		accept_event()

## Shows the token about to land here, dimmed, just above the ordinary token; null hides it.
func set_incoming(token: Token, tip: String) -> void:
	_incoming.visible = token != null
	if _incoming.visible:
		_incoming.apply_token(token)
		_incoming.tooltip_text = tip
		_incoming.mouse_filter = Control.MOUSE_FILTER_STOP

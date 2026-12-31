extends Control
class_name GearSelect

# The gear screen (owner 12-31), opened from the title screen's GEAR button.
# Lists the hunter's stash (PlayerResource.gear_stash); clicking a card wears or removes it, up to PlayerResource.MAX_GEAR.
# Worn pieces live on RunState.player_data.gear_list, are saved on every change, and are granted at run start. Built in code: the scene is only this root.

const MAIN_MENU := "res://ui/main_menu/main_menu.tscn"
const CARD_SIZE := Vector2(420, 230)
const STAR_SIZE := Vector2(110, 110)
const TEXT_COLOR := Color(0.807843, 0.952941, 0.866667)
const DIM_COLOR := Color(0.454902, 0.721569, 0.564706)

## "Worn 2 / 4"
var _count_label : Label
## gear → its card button
var _card_dict : Dictionary = {}


## Builds the screen from the hunter's stash.
func _ready() -> void:
	set_anchors_preset(Control.PRESET_FULL_RECT)
	var background := ColorRect.new()
	background.color = Color(0.03, 0.03, 0.055)
	background.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(background)
	var column := VBoxContainer.new()
	column.set_anchors_preset(Control.PRESET_FULL_RECT)
	column.offset_left = 80
	column.offset_top = 60
	column.offset_right = -80
	column.offset_bottom = -60
	column.add_theme_constant_override("separation", 24)
	add_child(column)
	var header := HBoxContainer.new()
	column.add_child(header)
	header.add_child(_label("GEAR", 56, Color.WHITE))
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	header.add_child(spacer)
	_count_label = _label("", 32, DIM_COLOR)
	header.add_child(_count_label)
	var grid := GridContainer.new()
	grid.columns = 4
	grid.add_theme_constant_override("h_separation", 20)
	grid.add_theme_constant_override("v_separation", 20)
	column.add_child(grid)
	for gear in RunState.player_data.gear_stash:
		grid.add_child(_make_card(gear))
	var back := Button.new()
	back.text = "BACK"
	back.custom_minimum_size = Vector2(240, 64)
	back.add_theme_font_size_override("font_size", 28)
	back.pressed.connect(func(): get_tree().change_scene_to_file(MAIN_MENU))
	column.add_child(back)
	_refresh()


# The card shows the star, then the prefix and the suffix as their offer cards would read at tier 1.
## One gear card: a toggle button holding the star and the piece's two mods.
func _make_card(gear: Gear) -> Button:
	var card := Button.new()
	card.toggle_mode = true
	card.custom_minimum_size = CARD_SIZE
	card.pressed.connect(_on_card_pressed.bind(gear))
	var row := HBoxContainer.new()
	row.set_anchors_preset(Control.PRESET_FULL_RECT)
	row.offset_left = 12
	row.offset_right = -12
	row.add_theme_constant_override("separation", 12)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	card.add_child(row)
	var star := GearStar.new()
	star.custom_minimum_size = STAR_SIZE
	star.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	star.star_seed = gear.gear_name
	star.color = gear.icon_color()
	star.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(star)
	var text := _label(_gear_text(gear), 17, TEXT_COLOR)
	text.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
	text.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	text.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	text.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(text)
	_card_dict[gear] = card
	return card


## The piece's two mods in words.
func _gear_text(gear: Gear) -> String:
	var lines : Array[String] = []
	for pair in [[gear.prefix, gear.prefix_tier], [gear.suffix, gear.suffix_tier]]:
		if pair[0]:
			lines.append("%s t%d: %s" % [pair[0].title(), pair[1], pair[0].describe(pair[1])] if not pair[0] is BoonCatalog.NONE_EFFECT else pair[0].description)
	return "\n\n".join(lines)


## Wears or removes a piece; a fifth piece is refused.
func _on_card_pressed(gear: Gear) -> void:
	var worn : Array[Gear] = RunState.player_data.gear_list
	if gear in worn:
		worn.erase(gear)
	elif worn.size() < PlayerResource.MAX_GEAR:
		worn.append(gear)
	RunState.save_player()
	_refresh()


## Syncs every card's pressed look and the worn count with the worn list.
func _refresh() -> void:
	var worn : Array[Gear] = RunState.player_data.gear_list
	for gear in _card_dict:
		var card : Button = _card_dict[gear]
		card.set_pressed_no_signal(gear in worn)
		card.modulate = Color.WHITE if gear in worn or worn.size() < PlayerResource.MAX_GEAR else Color(1, 1, 1, 0.45)
	_count_label.text = "Worn %d / %d" % [worn.size(), PlayerResource.MAX_GEAR]


## A plain label.
func _label(text: String, font_size: int, font_color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", font_color)
	return label

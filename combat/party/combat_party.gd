extends CombatPC
class_name CombatParty

# The Party combat screen (ui-spec Branch 6): each die is drawn as a girl who walks between the three stations.
# Inherits everything from CombatPC (equations, HP plates, incoming box, flash, ✕ / ✓, rotate, keys); replaces only the dice widgets
# and where the incoming box sits. Widgets are built in code under %Stage so the flash and the Mods button stay on top.

## each die's girl by element: [texture, source art width, figure box in source units (head top to feet), torso-centre x]
const GIRL := {
	Rollables.Element.RED: [preload("res://assets/girls/maggie.svg"), 360.0, Rect2(272, 391, 81, 183), 308.2],
	Rollables.Element.GREEN: [preload("res://assets/girls/emma.svg"), 360.0, Rect2(272, 395, 81, 179), 307.7],
	Rollables.Element.BLUE: [preload("res://assets/girls/cindy.svg"), 360.0, Rect2(272, 395, 81, 179), 307.7],
}
## station centres (spec Branch 6 §2, 240 pitch mirrored around x 960)
const CREW_X : Array[float] = [280.0, 520.0, 760.0]
const MONSTER_X : Array[float] = [1160.0, 1400.0, 1640.0]
const CAPTION_Y : float = 164.0
const NUMBER_Y : float = 204.0
const CREW_CAPTION_LIST : Array[String] = ["B A S E", "M U L T", "A N T I"]
const MONSTER_CAPTION_LIST : Array[String] = ["B A S E", "M U L T", "A R M O U R"]
## caption colours by slot (spec Branch 6 §3)
const SLOT_HUE_LIST : Array[Color] = [Color("e480e2"), Color("8dbe31"), Color("1bc2ca")]
## the incoming-token box: centred on x 960, just above the verdict (owner 12-20)
const INCOMING_BOX_RECT := Rect2(760, 866, 400, 40)

## the crew member drawn for each element's die
var _crew_by_element : Dictionary = {}
## the monster's BASE / MULT / ARMOUR readouts
var _readout_list : Array[MonsterReadout] = []
## the slot-token badge after each crew station's caption
var _station_token_list : Array[TokenIcon] = []
## the latest resolved preview, read by the dice painters for ranges and cut colours
var _last_preview : Dictionary = {}
## false until the first paint, so the crew snap into place instead of walking in
var _placed : bool = false


## Builds the crew, their station captions and slot badges, and the monster's readouts under %Stage.
func _bind_dice() -> void:
	var stage : Control = %Stage
	for i in 3:
		var caption := Label.new()
		caption.text = CREW_CAPTION_LIST[i]
		caption.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		caption.add_theme_font_size_override("font_size", 26)
		caption.add_theme_color_override("font_color", SLOT_HUE_LIST[i])
		caption.mouse_filter = Control.MOUSE_FILTER_IGNORE
		caption.position = Vector2(CREW_X[i] - CrewMember.WIDTH / 2, CAPTION_Y)
		caption.size = Vector2(CrewMember.WIDTH, 32)
		stage.add_child(caption)
		var badge : TokenIcon = CrewMember.TOKEN_ICON.instantiate()
		stage.add_child(badge)
		badge.position = Vector2(CREW_X[i] + 84, CAPTION_Y + 2)   # after the caption; stays with the station
		badge.visible = false
		_station_token_list.append(badge)
	for element in GIRL:
		var member := CrewMember.new()
		stage.add_child(member)
		var girl : Array = GIRL[element]
		member.configure(girl[0], girl[1], girl[2], girl[3], ELEMENT_HUE.get(element, Color.WHITE))
		member.position.y = NUMBER_Y
		member.pressed.connect(_on_crew_pressed.bind(element))
		_crew_by_element[element] = member
	for i in 3:
		var readout := MonsterReadout.new()
		stage.add_child(readout)
		readout.position = Vector2(MONSTER_X[i] - MonsterReadout.WIDTH / 2, CAPTION_Y)
		readout.set_caption(MONSTER_CAPTION_LIST[i], SLOT_HUE_LIST[i])
		_readout_list.append(readout)


## Puts the incoming-token box centred just above the Deal / Take verdict.
func _place_incoming_box() -> void:
	add_child(_incoming_box)
	_incoming_box.position = INCOMING_BOX_RECT.position
	_incoming_box.size = INCOMING_BOX_RECT.size


## Keeps the resolved preview for the dice painters, then paints as the PC screen does.
func _push_view(r: Dictionary) -> void:
	_last_preview = r
	super(r)


## A click on a girl picks the column her die stands in.
func _on_crew_pressed(element: int) -> void:
	for i in _run_dice_list.size():
		if _run_dice_list[i].element == element:
			_on_die_pressed(i)
			return


# BASE and MULT show the preview's values after cuts (red when cut); ANTI shows its projected value; a pending gamble shows "?".
## Walks each girl to her die's column and paints her number, selection and token, plus the station slot badges.
func _push_player_dice() -> void:
	var r : Dictionary = _last_preview
	var pattern : Array = _project(_face_values(), _elements())
	for i in _run_dice_list.size():
		var die : DiceResource = _run_dice_list[i]
		var member : CrewMember = _crew_by_element[die.element]
		member.move_to(CREW_X[i] - CrewMember.WIDTH / 2, _placed)
		var text : String = str(pattern[i])
		var cut : bool = false
		var tip : String = ""
		if _pending[i]:
			text = "?"
		elif i == 0 and not r.is_empty():
			text = _range_str(r.per_hit[0], r.per_hit[1])
			cut = r.per_hit[1] < r.raw_base[1]
			tip = _cut_tip(die.current_value, r.per_hit[0], r.per_hit[1])
		elif i == 1 and not r.is_empty():
			text = _range_str(r.hits[0], r.hits[1])
			cut = r.hits[1] < r.raw_mult[1]
			tip = _cut_tip(die.current_value, r.hits[0], r.hits[1])
		else:
			tip = _cut_tip(die.current_value, pattern[i], pattern[i])   # ANTI: only an Anti mark cuts it
		member.set_number(OPERATORS[i], text, Color(REDUCED_HEX) if cut else ELEMENT_HUE.get(die.element, Color.WHITE))
		member.set_number_tooltip(tip)
		member.set_selected(i == _picked)
		member.set_token(die.current_token)
		var slot_token : Token = _player_slot_token_list[i]
		_station_token_list[i].visible = not slot_token.is_empty()
		if _station_token_list[i].visible:
			_station_token_list[i].apply_token(slot_token)
	_placed = true


# BASE / MULT come from the preview after the player's anti; ARMOUR is cut only by a Blue die in ANTI (strip), doubled under Vuln exposure.
## Paints the monster's three readouts (white, red when cut) and the tokens on them.
func _push_mark_dice() -> void:
	var r : Dictionary = _last_preview
	var pattern : Array = _monster_pattern()
	for i in _readout_list.size():
		var text : String = str(pattern[i])
		var cut : bool = false
		var tip : String = ""
		if i == 0 and not r.is_empty():
			text = _range_str(r.m_per_hit[0], r.m_per_hit[1])
			cut = r.m_per_hit[1] < pattern[0]
			tip = _cut_tip(pattern[0], r.m_per_hit[0], r.m_per_hit[1])
		elif i == 1 and not r.is_empty():
			text = _range_str(r.m_hits[0], r.m_hits[1])
			cut = r.m_hits[1] < pattern[1]
			tip = _cut_tip(pattern[1], r.m_hits[0], r.m_hits[1])
		elif i == 2 and _run_dice_list[2].element == Rollables.Element.BLUE:
			if _pending[2]:
				text = "?"
				cut = pattern[2] > 0
			else:
				var strip : int = _project(_face_values(), _elements())[2] * (2 if 2 in _ledger_mods().get("exposure", []) else 1)
				var left : int = maxi(pattern[2] - strip, 0)
				text = str(left)
				cut = left < pattern[2]
				tip = _cut_tip(pattern[2], left, left)
		_readout_list[i].set_number(text, cut)
		_readout_list[i].set_number_tooltip(tip)
		_readout_list[i].set_token(_monster_token_list[i])


# Owner 12-21: one total cut, no cause breakdown ("8 − 4"); a pending range shows as "8 − 2~4".
## Hover text for a number shown below its raw value, or "" when nothing cut it.
func _cut_tip(raw: int, shown_lo: int, shown_hi: int) -> String:
	var cut_hi : int = raw - shown_lo
	if cut_hi <= 0:
		return ""
	return "%d − %s" % [raw, _range_str(maxi(raw - shown_hi, 0), cut_hi)]

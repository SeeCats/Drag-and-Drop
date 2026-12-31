extends CombatPC
class_name CombatParty

# The Party combat screen (ui-spec Branch 6): each die is drawn as a girl who walks between the three stations.
# Inherits everything from CombatPC (equations, HP plates, incoming box, flash, ✕ / ✓, rotate, keys); replaces only the dice widgets
# and where the incoming box sits. Widgets are built in code under %Stage so the flash and the Mods button stay on top.

# Owner 12-21: AI line-art placeholders (864×1152, transparent, Cindy mirrored to face the monster); to be replaced. The old fill SVGs stay in assets/girls.
## each die's girl by element: [texture, source art width, figure box in source units (head top to feet), torso-centre x]
const GIRL := {
	Rollables.Element.RED: [preload("res://assets/girls/maggie.png"), 864.0, Rect2(208, 102, 448, 948), 496.0],
	Rollables.Element.GREEN: [preload("res://assets/girls/emma.png"), 864.0, Rect2(179, 94, 392, 965), 512.0],
	Rollables.Element.BLUE: [preload("res://assets/girls/cindy.png"), 864.0, Rect2(200, 96, 370, 972), 502.0],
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

## the crew member drawn for each element's die
var _crew_by_element : Dictionary = {}
## the monster's BASE / MULT / ARMOUR readouts
var _readout_list : Array[MonsterReadout] = []
## the slot-token badge after each crew station's caption
var _station_token_list : Array[TokenIcon] = []
## the dimmed slot token about to land on each station, above its badge (owner 12-21)
var _station_ghost_list : Array[TokenIcon] = []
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
		var ghost : TokenIcon = CrewMember.TOKEN_ICON.instantiate()
		stage.add_child(ghost)
		ghost.position = Vector2(badge.position.x, badge.position.y - CrewMember.GHOST_RISE)
		ghost.modulate.a = CrewMember.GHOST_ALPHA
		ghost.visible = false
		_station_ghost_list.append(ghost)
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


# Owner 12-21: the Party screen drops the incoming-token box; each incoming token shows as a ghost above its own spot instead.
## Frees the PC screen's incoming box (the ghosts replace it).
func _place_incoming_box() -> void:
	_incoming_box.free()
	_incoming_box = null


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
		var table : String = r.face_tips[i] if r.has("face_tips") else ""   # owner 12-23: what she can roll next, with odds
		member.set_faces_tooltip(tip + ("\n" if tip != "" and table != "" else "") + table)   # one hover on the whole girl, drawn as a table
		member.set_number_tooltip("")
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
		_readout_list[i].set_slot_token(_monster_slot_token_list[i])


# Owner 12-21: one total cut, no cause breakdown ("8 − 4"); a pending range shows as "8 − 2~4".
## Hover text for a number shown below its raw value, or "" when nothing cut it.
func _cut_tip(raw: int, shown_lo: int, shown_hi: int) -> String:
	var cut_hi : int = raw - shown_lo
	if cut_hi <= 0:
		return ""
	return "%d − %s" % [raw, _range_str(maxi(raw - shown_hi, 0), cut_hi)]


# Commit writes (exact since the run seed: keyed draws, owner ruling (a)) and the monster's next-round placements
# (drawn with next round's key, in landing order). One ghost per spot: the last to land shows; the hover lists all.
## Paints the ghosts of every token about to land: dimmed, above the spot's ordinary token.
func _push_incoming() -> void:
	var planning : bool = CombatState.current_state == CombatState.State.PLAYER_PLANNING
	var cell_dict : Dictionary = {}   # [row, index] → [[write, timing], ...] in landing order
	if planning:
		for write in _preview_placements():
			cell_dict.get_or_add([write.row, write.index], []).append([write, "Lands when you commit.", 0])
		if _monster and _monster.current_pattern:   # current_pattern already points at next round during planning
			var rng : RandomNumberGenerator = RunState.keyed_rng(["monster_place"], 1)
			for placement in _monster.current_pattern.placement_list:
				if placement and placement.glyph:
					var write : TokenWrite = placement.to_write(rng)
					cell_dict.get_or_add([write.row, write.index], []).append([write, "The monster places it next round.", 1])
	for i in 3:
		_station_ghost_list[i].visible = false
		_readout_list[i].set_incoming(null, "")
		_readout_list[i].set_slot_incoming(null, "")
	for member in _crew_by_element.values():
		member.set_incoming(null, "")
	for cell in cell_dict:
		var entry_list : Array = cell_dict[cell]
		var last : Array = entry_list.back()
		var token : Token = _ghost_token(last[0], last[2])
		var tip : String = "\n\n".join(entry_list.map(func(e): return _ghost_token(e[0], e[2]).glyph.describe_token(_ghost_token(e[0], e[2])) + "\n" + e[1]))
		match cell[0]:
			TokenWrite.Row.DICE:
				_crew_by_element[_run_dice_list[cell[1]].element].set_incoming(token, tip)   # a die token rides with the die standing there
			TokenWrite.Row.SLOT:
				_station_ghost_list[cell[1]].apply_token(token)
				_station_ghost_list[cell[1]].tooltip_text = tip
				_station_ghost_list[cell[1]].visible = true
			TokenWrite.Row.MONSTER:
				_readout_list[cell[1]].set_incoming(token, tip)
			TokenWrite.Row.MONSTER_SLOT:
				_readout_list[cell[1]].set_slot_incoming(token, tip)


# The landing roll is a keyed draw on the cell (owner 12-21), so the ghost shows the pips the token will land with.
## The token a staged write will become (round_offset 1 = a monster placement landing next round).
func _ghost_token(write: TokenWrite, round_offset: int) -> Token:
	var token := Token.new()
	_land_on(token, write, round_offset)
	return token

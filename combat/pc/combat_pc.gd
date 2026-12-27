extends CombatRework
class_name CombatPC

# The PC "Solo" combat screen (ui-spec v3 §2, Branch 3 layout). All game logic is inherited
# from CombatRework; this script only binds the PC widgets, paints them, and maps PC input.

const DIE_TEXTURE := {
	Rollables.Element.RED: preload("res://assets/pc/die-magenta.svg"),
	Rollables.Element.GREEN: preload("res://assets/pc/die-lime.svg"),
	Rollables.Element.BLUE: preload("res://assets/pc/die-cyan.svg"),
}
const ELEMENT_HUE := {
	Rollables.Element.RED: Color("e480e2"),
	Rollables.Element.GREEN: Color("8dbe31"),
	Rollables.Element.BLUE: Color("1bc2ca"),
}
const OPERATORS : Array[String] = ["+", "×", "−"]
const REDUCED_HEX := "#cf6679"
## inline glyph height on the equation lines (their font is 40)
const EQUATION_ICON := 36
const FLASH_WIN := Color("8fd9ad")
const FLASH_LOSS := Color("cf8a8a")
## seconds the resolution flash stays up before the scene moves on
const FLASH_HOLD := 1.2
const HP_TWEEN := 0.25

var _player_dice : Array[DieView] = []
var _mark_dice : Array[DieView] = []
var _slot_token_icons : Array[TokenIcon] = []
var _deal_eq : RichTextLabel
var _take_eq : RichTextLabel
var _hunter_fill : ProgressBar
var _hunter_loss : ProgressBar
var _mark_fill : ProgressBar
var _mark_loss : ProgressBar
var _hunter_hp_text : Label
var _mark_hp_text : Label
var _round_label : Label
var _flash : Label
var _mark_art : TextureRect
## icons of every token about to land (your commit placements + the monster's next-round placements); hover shows where
var _incoming_box : HBoxContainer
## the first-clicked die waiting for a swap partner, or -1
var _picked : int = -1
## rounds planned this fight, for the round label
var _round : int = 0


## Finds the PC widgets and hooks clicks, buttons, and chevrons.
func _bind_view() -> void:
	_bind_dice()
	_deal_eq = %DealEq
	_take_eq = %TakeEq
	_hunter_fill = %Fill
	_hunter_loss = %Loss
	_mark_fill = %MFill
	_mark_loss = %MLoss
	_hunter_hp_text = %HunterHpText
	_mark_hp_text = %MarkHpText
	_round_label = %RoundLabel
	_flash = %Flash
	_mark_art = %MarkArt
	_incoming_box = HBoxContainer.new()
	_incoming_box.alignment = BoxContainer.ALIGNMENT_CENTER
	_incoming_box.add_theme_constant_override("separation", 8)
	_place_incoming_box()
	%CancelX.pressed.connect(cancel)
	%CommitV.pressed.connect(commit)
	%ChevL.pressed.connect(_rotate_by.bind(2))   # ‹ = shift left one = right two
	%ChevR.pressed.connect(_rotate_by.bind(1))


## Finds the dice views and hooks their clicks (a screen with other dice widgets overrides this).
func _bind_dice() -> void:
	_player_dice = [%PDie0, %PDie1, %PDie2]
	_mark_dice = [%MDie0, %MDie1, %MDie2]
	_slot_token_icons = [%PSlotTok0, %PSlotTok1, %PSlotTok2]
	for i in _player_dice.size():
		_player_dice[i].pressed.connect(_on_die_pressed.bind(i))
	for view in _mark_dice:
		view.mouse_filter = Control.MOUSE_FILTER_IGNORE   # the mark's pattern is display only


## Adds the incoming-token box just above the monster's dice (a screen with another layout overrides this).
func _place_incoming_box() -> void:
	_mark_dice[0].get_parent().add_child(_incoming_box)
	_incoming_box.position = Vector2(_mark_dice[0].position.x, _mark_dice[0].position.y - 58)
	_incoming_box.size = Vector2(_mark_dice[2].position.x + _mark_dice[2].size.x - _mark_dice[0].position.x, 40)


## Paints dice, the mark's pattern, the equations, HP, and the status lines.
func _push_view(r: Dictionary) -> void:
	_push_player_dice()
	_push_mark_dice()
	_push_equations(r)
	_push_hp(r)
	_push_status()
	_push_incoming()


## Player dice: element art, operator by column, face text, selection ring, tokens.
func _push_player_dice() -> void:
	for i in _player_dice.size():
		var die : DiceResource = _run_dice_list[i]
		var view : DieView = _player_dice[i]
		view.die_texture = DIE_TEXTURE.get(die.element)
		view.operator = OPERATORS[i]
		view.value = "?" if _pending[i] else _face_text(i, die)
		view.ring_color = ELEMENT_HUE.get(die.element, Color.WHITE)
		view.selected = i == _picked
		view.set_token(die.current_token)
		var slot_token : Token = _player_slot_token_list[i]
		_slot_token_icons[i].visible = not slot_token.is_empty()
		if _slot_token_icons[i].visible:
			_slot_token_icons[i].apply_token(slot_token)


## The mark's committed pattern as three dice in the pattern's own colours, with the monster's chip tokens.
func _push_mark_dice() -> void:
	var projected : MonsterProjectEvent = _project_monster()
	var pattern : Array = projected.to_pattern()
	var elements : Array = projected.color_list
	for i in _mark_dice.size():
		_mark_dice[i].die_texture = DIE_TEXTURE.get(elements[i])
		_mark_dice[i].operator = OPERATORS[i]
		_mark_dice[i].value = str(pattern[i])
		_mark_dice[i].set_token(_monster_token_list[i])


# Reduced terms (cut by the other side's anti) show only their final number, in red (ui-spec v3 §2).
## The Deal / Take lines; hidden outside planning; a sure kill reads Take 0.
func _push_equations(r: Dictionary) -> void:
	var planning : bool = CombatState.current_state == CombatState.State.PLAYER_PLANNING
	_deal_eq.visible = planning
	_take_eq.visible = planning
	if not planning:
		return
	var deal_cut : bool = r.per_hit[1] < r.raw_base[1] or r.hits[1] < r.raw_mult[1]
	var bonus : String = ""   # in the order damage is paid: the attack's own extras, then commit payouts by family
	bonus += _plus(_icon_term(r.deal_vuln, BoonCatalog.G["vuln"]))
	bonus += _plus(_icon_term(r.deal_puncture, BoonCatalog.G["puncture"]))
	bonus += _plus(_icon_term(r.deal_payback, BoonCatalog.G["shield"]))
	for glyph_id in r.commit_terms:   # owner 12-21: every commit payout carries its family's icon
		var amount_range : Array = r.commit_terms[glyph_id]
		if BoonCatalog.G.has(glyph_id):
			bonus += _plus(_icon_term(amount_range, BoonCatalog.G[glyph_id]))
		elif amount_range[1] > 0:
			bonus += " + " + _range_str(amount_range[0], amount_range[1])   # an id with no catalog glyph: number only
	_deal_eq.text = "[center]Deal %s × %s%s = %s[/center]" % [
		_term(r.per_hit, r.per_hit[1] < r.raw_base[1]),
		_term(r.hits, r.hits[1] < r.raw_mult[1]),
		bonus,
		_term(r.deal_total, deal_cut)]
	var pattern : Array = _monster_pattern()
	var mhp : int = _monster.hp.current_hp if _monster and _monster.hp else _monster_hp
	if r.deal_total[0] >= mhp:
		_take_eq.text = "[center]Take 0[/center]"   # a sure kill skips the counter
		return
	var take_cut : bool = r.m_per_hit[1] < pattern[0] or r.m_hits[1] < pattern[1]
	var extra : String = ""
	for hit in r.m_extra:
		extra += " + %d" % hit   # extra hits (Toxic) land after anti, never cut
	var shield : String = _icon_term(r.m_shield, BoonCatalog.G["shield"])
	if shield != "":
		extra += " − " + shield   # absorbed after anti and extra hits
	_take_eq.text = "[center]Take %s × %s%s = %s[/center]" % [
		_term(r.m_per_hit, r.m_per_hit[1] < pattern[0]),
		_term(r.m_hits, r.m_hits[1] < pattern[1]),
		extra,
		_term(r.take, take_cut)]


# Owner 12-17: one mixed row above the monster's dice; timing and destination live in the hover only.
## Fills the incoming box: the staged move's placements (at commit), then the monster's placements for next round.
func _push_incoming() -> void:
	for child in _incoming_box.get_children():
		_incoming_box.remove_child(child)
		child.queue_free()
	_incoming_box.visible = CombatState.current_state == CombatState.State.PLAYER_PLANNING
	if not _incoming_box.visible:
		return
	var cell_text := func(row: TokenWrite.Row, index: int, random: bool) -> String:
		var slot_word : String = ["BASE", "MULT", "ANTI"][clampi(index, 0, 2)]
		match row:
			TokenWrite.Row.DICE:
				return "a random die of yours" if random else "your die on %s" % slot_word
			TokenWrite.Row.SLOT:
				return "a random slot of yours" if random else "your %s slot" % slot_word
		return "a random monster spot" if random else "the monster's %s" % slot_word
	var value_text := func(glyph: Glyph, pips: int, die_bonus: int) -> String:
		if glyph.die_size > 0:
			return " 1d%d%s" % [glyph.die_size + die_bonus, " + %d" % pips if pips > 0 else ""]
		var total : int = glyph.base_pips + pips
		return " %d" % total if total > 0 else ""
	var entry_list : Array = []   # [glyph, hover line]
	for write in _preview_placements():
		var where : String = write.target_text if write.target_text != "" else cell_text.call(write.row, write.index, false)
		entry_list.append([write.glyph, _incoming_text(write.glyph, value_text.call(write.glyph, write.pips + write.bonus_pips, write.die_size_bonus), "at commit", where)])
	if _monster and _monster.current_pattern:   # current_pattern already points at next round during planning
		for placement in _monster.current_pattern.placement_list:
			if placement and placement.glyph:
				entry_list.append([placement.glyph, _incoming_text(placement.glyph, value_text.call(placement.glyph, placement.pips, 0), "next round", cell_text.call(placement.row, placement.index, placement.random))])
	for entry in entry_list:
		var glyph : Glyph = entry[0]
		if glyph.texture == null:
			continue
		var icon := TextureRect.new()
		icon.texture = glyph.texture
		icon.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		icon.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		icon.custom_minimum_size = Vector2(32, 32)
		icon.mouse_filter = Control.MOUSE_FILTER_STOP   # tooltips need the mouse
		icon.tooltip_text = entry[1]
		_incoming_box.add_child(icon)


## One hover line for an incoming token: "Vuln 1 · lands at commit → the monster's MULT".
func _incoming_text(glyph: Glyph, value_text: String, timing: String, where: String) -> String:
	var token_name : String = glyph.id.replace("_dice", "").replace("_slot", "").replace("_", " ")
	return "%s%s · lands %s → %s" % [token_name[0].to_upper() + token_name.substr(1), value_text, timing, where]


## " + term", or "" for an empty term.
func _plus(term: String) -> String:
	return " + " + term if term != "" else ""


## An amount followed by its family's glyph drawn inline ("2 [vuln icon]"); "" when the amount is always 0.
func _icon_term(amount_range: Array, glyph: Glyph) -> String:
	if amount_range[1] <= 0:
		return ""
	return "%s [img height=%d]%s[/img]" % [_range_str(amount_range[0], amount_range[1]), EQUATION_ICON, glyph.texture.resource_path]


## One equation term: "5" or "3~8", red when reduced.
func _term(range_pair: Array, reduced: bool) -> String:
	var text : String = _range_str(range_pair[0], range_pair[1])
	return "[color=%s]%s[/color]" % [REDUCED_HEX, text] if reduced else text


# Planning shows the pending loss (fill = worst-case survivor, loss segment = the drop);
# outside planning the bars follow live HP through the hp_changed tweens.
## Both HP plates: bar values and "20/20" or "20 → 14" text.
func _push_hp(r: Dictionary) -> void:
	var php : int = _player.hp.current_hp if _player and _player.hp else _player_hp
	var pmax : int = _player.hp.max_hp if _player and _player.hp else _player_max_hp
	var mhp : int = _monster.hp.current_hp if _monster and _monster.hp else _monster_hp
	var mmax : int = _monster.hp.max_hp if _monster and _monster.hp else _monster_max_hp
	for bar in [_hunter_fill, _hunter_loss]:
		bar.max_value = pmax
	for bar in [_mark_fill, _mark_loss]:
		bar.max_value = mmax
	if CombatState.current_state != CombatState.State.PLAYER_PLANNING:
		_hunter_hp_text.text = "%d/%d" % [php, pmax]
		var shown : int = mhp - (_monster.hp.overkill if _monster and _monster.hp else 0)   # owner 12-21: overkill reads as negative HP
		_mark_hp_text.text = "%d/%d" % [shown, mmax]
		return
	var kill : bool = r.deal_total[0] >= mhp   # commit payouts land before the attack
	var p_lo : int = php if kill else maxi(php - r.take[1], 0)
	var p_hi : int = php if kill else maxi(php - r.take[0], 0)
	var m_lo : int = mhp - r.deal_total[1]   # no floor: the preview shows overkill as negative HP (the bar clamps itself)
	var m_hi : int = mhp - r.deal_total[0]
	_hunter_loss.value = php
	_hunter_fill.value = p_lo
	_mark_loss.value = mhp
	_mark_fill.value = m_lo
	_hunter_hp_text.text = _hp_line(php, pmax, p_lo, p_hi)
	_mark_hp_text.text = _hp_line(mhp, mmax, m_lo, m_hi)


## "20/20" when nothing changes, else "20 → 14" (or "20 → 12~16" on a gamble).
func _hp_line(current: int, maximum: int, lo: int, hi: int) -> String:
	if lo == current and hi == current:
		return "%d/%d" % [current, maximum]
	return "%d → %s" % [current, _range_str(lo, hi)]


## Round label and the win / loss flash.
func _push_status() -> void:
	var state : int = CombatState.current_state
	_round_label.text = "%s · Round %d" % [_phase_word(state).capitalize(), maxi(_round, 1)]
	_flash.visible = state in [CombatState.State.WIN, CombatState.State.LOSE]
	if state == CombatState.State.WIN:
		_flash.text = "Mark terminated"
		_flash.add_theme_color_override("font_color", FLASH_WIN)
	elif state == CombatState.State.LOSE:
		_flash.text = "Link lost — jacked out"
		_flash.add_theme_color_override("font_color", FLASH_LOSS)


# Tap-tap swap: the first die picked is the one that lands on the second slot and rerolls.
# A new move replaces the staged one (Branch 3): the swap applies to the round-start hand.
## Handles a click on a player die.
func _on_die_pressed(i: int) -> void:
	if CombatState.current_state != CombatState.State.PLAYER_PLANNING:
		return
	if move_done:
		return   # owner 12-21: one move per turn; ✕ clears the staged move before another
	if _picked == -1 or _picked == i:
		_picked = i if _picked == -1 else -1
		render()
		return
	var source : int = _picked
	_picked = -1
	if not can_swap():
		render()
		return
	request_swap(source, i)


# Rotations compose against the round-start hand: two › steps are one rotate of 2, three are no move.
# A staged swap blocks the chevrons (owner 12-21: one move per turn); further chevron clicks only adjust a staged rotate.
## Rotates the whole row right by k (1 = ›, 2 = ‹); does nothing while a swap is staged.
func _rotate_by(k: int) -> void:
	if CombatState.current_state != CombatState.State.PLAYER_PLANNING:
		return
	if _turn_action.get("type") == "swap":
		return
	var total : int = k
	if _turn_action.get("type") == "rotate":
		total = (int(_turn_action.get("to", 0)) + k) % _run_dice_list.size()
	_picked = -1
	if move_done:
		cancel()
	if total == 0:
		render()
		return
	_shift_right(_run_dice_list, total)
	_turn_action = {"type": "rotate", "from": 0, "to": total}
	move_done = true
	render()


## Clears the pick, then reverts to the round-start hand.
func cancel() -> void:
	_picked = -1
	super()


## Space commits, Esc cancels; F1 falls through to the debug readout (Tab belongs to ModsButton).
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo:
		if event.keycode == KEY_SPACE:
			commit()
			get_viewport().set_input_as_handled()
			return
		if event.keycode == KEY_ESCAPE:
			cancel()
			get_viewport().set_input_as_handled()
			return
	super(event)


## Counts rounds for the label; a new fight restarts the count.
func _on_state_changed(from, to) -> void:
	if to == CombatState.State.PLAYER_PLANNING:
		_round += 1
		_picked = -1
	super(from, to)
	if to == CombatState.State.WIN:
		_round = 0


## Holds the win flash on screen, then lets the inherited victory flow move on.
func _on_victory() -> void:
	await get_tree().create_timer(FLASH_HOLD).timeout
	super()


## Shows the room's monster art.
func _push_monster_texture() -> void:
	if _mark_art and _monster and _monster.data:
		_mark_art.texture = _monster.data.texture


## Snaps both bars to live HP (resolve start, respawn).
func _sync_rings_exact() -> void:
	if _monster and _monster.hp:
		_mark_fill.max_value = _monster.hp.max_hp
		_mark_loss.max_value = _monster.hp.max_hp
		_mark_fill.value = _monster.hp.current_hp
		_mark_loss.value = _monster.hp.current_hp
	if _player and _player.hp:
		_hunter_fill.max_value = _player.hp.max_hp
		_hunter_loss.max_value = _player.hp.max_hp
		_hunter_fill.value = _player.hp.current_hp
		_hunter_loss.value = _player.hp.current_hp


## Drains the mark's bar as hits land (planning and round start keep the preview).
func _on_monster_hp_changed(current: int, maximum: int) -> void:
	if CombatState.current_state in [CombatState.State.PLAYER_PLANNING, CombatState.State.ROUND_START]:
		return
	_tween_bar_pair(_mark_fill, _mark_loss, current)
	_mark_hp_text.text = "%d/%d" % [current - (_monster.hp.overkill if _monster and _monster.hp else 0), maximum]   # overkill reads as negative HP


## Drains the hunter's bar as hits land.
func _on_player_hp_changed(current: int, maximum: int) -> void:
	if CombatState.current_state in [CombatState.State.PLAYER_PLANNING, CombatState.State.ROUND_START]:
		return
	_tween_bar_pair(_hunter_fill, _hunter_loss, current)
	_hunter_hp_text.text = "%d/%d" % [current, maximum]


## Tweens a fill/loss bar pair to one value.
func _tween_bar_pair(fill: ProgressBar, loss: ProgressBar, target: int) -> void:
	var tween : Tween = create_tween().set_parallel()
	tween.tween_property(fill, "value", target, HP_TWEEN)
	tween.tween_property(loss, "value", target, HP_TWEEN)


## The PC screen draws its own starfield node; skip the legacy one.
func _spawn_starfield() -> void:
	pass

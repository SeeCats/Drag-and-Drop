extends Control
class_name Voyage
# The frontier screen between rooms: pool, previewed leak, 3 room cards, and the player knob (HP).
# Card tap STAGES a pick; Confirm commits it, Cancel clears it — the staging/commit grammar.
# Node contract (unique names): %PoolLabel %LeakLabel %CardA %CardB %CardC %HpRing %DamagePreview %CancelButton %ConfirmButton

const COMBAT_SCENE := "res://combat/CombatRework.tscn"
const FLOOR_ONE := preload("res://voyage/floor_one.tres")

@onready var _pool_label : RichTextLabel = %PoolLabel
@onready var _leak_label : RichTextLabel = %LeakLabel
@onready var _card_list : Array[Button] = [%CardA, %CardB, %CardC]
@onready var _pass_card : Button = %CardD

## the staged-pass sentinel for _selected
const PASS := 3
@onready var _hp_ring : RadialBar = %HpRing
@onready var _knob_face : RichTextLabel = %DamagePreview
@onready var _cancel_button : Button = %CancelButton
@onready var _confirm_button : Button = %ConfirmButton

var _offer_list : Array[RoomResource] = []
## the staged card index; -1 = nothing staged
var _selected : int = -1
## true while the cards show a fight's boon offer instead of rooms
var _boon_mode : bool = false
## {effect, tier} offers while in boon mode
var _boon_list : Array = []


## Boot: open a run if none is active, draw the frontier, wire input, paint.
func _ready() -> void:
	ResourceLoader.load_threaded_request(COMBAT_SCENE)   # warm the fight scene behind the frontier (instant when already cached)
	if not RunState.active:
		RunState.start_run(FLOOR_ONE)
	if _check_cold_trail():
		return
	if RunState.pending_boon:
		_boon_mode = true
		_boon_list = RunState.draw_boons()
	_offer_list = RunState.draw_frontier()
	for i in _card_list.size():
		_card_list[i].pressed.connect(_on_card_pressed.bind(i))
	_pass_card.pressed.connect(_on_card_pressed.bind(PASS))
	_cancel_button.pressed.connect(_on_cancel)
	_confirm_button.pressed.connect(_on_confirm)
	_render()


# Demo cold-trail resolution: the run ends as an extraction and returns to the menu.
## Ends the run if the pool has fallen below the pursuit floor; true when it fired.
func _check_cold_trail() -> bool:
	if not RunState.trail_cold():
		return false
	RunLog.end_run("extracted")
	RunState.end_run()
	get_tree().change_scene_to_file.call_deferred("res://ui/main_menu/main_menu.tscn")
	return true


## the Tab-toggled run-boons overlay (debug; menu-button surface later)
var _mod_panel : ModReadoutPanel


## Tab toggles the run-boons readout.
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_TAB:
		if _mod_panel == null:
			_mod_panel = ModReadoutPanel.new()
			add_child(_mod_panel)
			_mod_panel.set_anchors_and_offsets_preset(Control.PRESET_CENTER_TOP, Control.PRESET_MODE_MINSIZE, 40)
		_mod_panel.toggle(_boon_readout())


## One line per run-granted boon: id, drawn tier, tier-filled description (base kit not listed).
func _boon_readout() -> String:
	var lines : Array[String] = ["[b]run boons[/b] (base kit not listed)"]
	if RunState.granted_list.is_empty():
		lines.append("none yet")
	for grant in RunState.granted_list:
		lines.append("%s  t%d — %s" % [grant.effect.id, grant.tier, grant.effect.describe(grant.tier)])
	return "\n".join(lines)


## Paints the pool, leak preview, cards, selection state, and the HP knob.
func _render() -> void:
	_pool_label.text = "[center]trail warmth: %d / %d  ·  minimum %d → %d[/center]" % [RunState.pool, RunState.floor_data.threshold, RunState.pursuit_floor(), RunState.pursuit_floor() + RunState.next_floor_rise]
	_leak_label.text = ""
	for i in _card_list.size():
		if _boon_mode:
			if i < _boon_list.size():
				_set_card(_card_list[i], _boon_text(_boon_list[i]), null, null)
			else:
				_set_card(_card_list[i], "", null, null)
		else:
			var room : RoomResource = _offer_list[i]
			var monster_texture : Texture2D = room.monster.texture if room.monster else room.texture
			var glyph_texture : Texture2D = room.boon_glyph.texture if room.boon_glyph else null
			_set_card(_card_list[i], _card_text(room), monster_texture, glyph_texture)
		_card_list[i].modulate = Color(1, 1, 1, 1.0 if _selected == -1 or _selected == i else 0.45)
	_pass_card.text = "SKIP\ntake nothing" if _boon_mode else "PASS\nlet these leads go\nredraw the trail\n%+d info" % -RunState.next_leak
	_pass_card.modulate = Color(1, 1, 1, 1.0 if _selected == -1 or _selected == PASS else 0.45)
	_confirm_button.disabled = _selected == -1
	var max_hp : int = RunState.player_data.max_hp
	_hp_ring.set_hp_range(RunState.player_hp, 0, 0, max_hp)
	_knob_face.text = "[center][font_size=13]HP[/font_size][/center]\n[center][font_size=30]%d[/font_size][/center]\n[center][font_size=13]/ %d[/font_size][/center]" % [RunState.player_hp, max_hp]


## heal fraction of max HP a campfire restores
const CAMPFIRE_HEAL := 0.3


## One card's face: type, name, threat, payout.
func _card_text(room: RoomResource) -> String:
	var lines : Array[String] = []
	lines.append(RoomResource.Type.keys()[room.type])
	if room.room_name != "":
		lines.append(room.room_name)
	if room.monster:
		var threat := "%s (%d hp)" % [room.monster.monster_name, room.monster.max_hp]
		if room.monster.life_count > 1:
			threat += " ×%d lives" % room.monster.life_count
		lines.append(threat)
	if room.type == RoomResource.Type.CAMPFIRE:
		lines.append("heal +%d hp" % int(RunState.player_data.max_hp * CAMPFIRE_HEAL))
	# the leak is folded into every option's number (net framing); it is never shown raw.
	# The boss card shows no info line at all — the hunt ends there, the economy doesn't matter.
	if room.type != RoomResource.Type.BOSS:
		lines.append("%+d info" % (room.info_payout - RunState.next_leak))
	return "\n".join(lines)


## Stages a card (tapping the staged card again clears it).
func _on_card_pressed(index: int) -> void:
	_selected = -1 if _selected == index else index
	_render()


## Clears the staged pick.
func _on_cancel() -> void:
	_selected = -1
	_render()


## Fills one card's face: left square, middle text, right square.
func _set_card(card: Button, card_text: String, left: Texture2D, right: Texture2D) -> void:
	card.get_node("Row/MonsterIcon").texture = left
	card.get_node("Row/CardLabel").text = card_text
	card.get_node("Row/GlyphIcon").texture = right


## One boon card's face: id, drawn tier, tier-filled description.
func _boon_text(offer: Dictionary) -> String:
	return "%s  (t%d)\n%s" % [offer.effect.id, offer.tier, offer.effect.describe(offer.tier)]


## Commits the staged pick: pay the leak, enter the room (or pass and redraw).
func _on_confirm() -> void:
	if _selected == -1:
		return
	if _boon_mode:
		if _selected != PASS and _selected < _boon_list.size():
			RunState.grant(_boon_list[_selected].effect, _boon_list[_selected].tier)
		RunState.pending_boon = false
		_boon_mode = false
		_selected = -1
		_render()   # the frontier offers were drawn at _ready; the cards just switch back to them
		return
	if _selected == PASS:
		_selected = -1
		RunState.pass_frontier()
		if _check_cold_trail():
			return
		_offer_list = RunState.draw_frontier()
		_render()
		return
	var room : RoomResource = _offer_list[_selected]
	_selected = -1
	RunState.advance(room)
	match room.type:
		RoomResource.Type.MONSTER, RoomResource.Type.ELITE, RoomResource.Type.BOSS:
			get_tree().change_scene_to_packed(ResourceLoader.load_threaded_get(COMBAT_SCENE))
		RoomResource.Type.CAMPFIRE:
			_rest()
		_:
			_rest()   # broker/trader are not built yet; they rest-and-redraw for now


# Campfire v1: heal ~30% of max, collect the room's payout, redraw the frontier in place.
## Resolves a no-fight room and offers the next frontier.
func _rest() -> void:
	RunState.player_hp = mini(RunState.player_hp + int(RunState.player_data.max_hp * CAMPFIRE_HEAL), RunState.player_data.max_hp)
	RunState.report_clear()
	if _check_cold_trail():
		return
	_offer_list = RunState.draw_frontier()
	_render()

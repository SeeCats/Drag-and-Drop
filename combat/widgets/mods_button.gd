extends Button
class_name ModsButton

# Bottom-right corner button (both screens): opens the run's mods panel; Tab does the same.
# The adapter between RunState and the dumb ModReadoutPanel, so neither screen owns a readout.

## gap between the panel and the button's top edge
const PANEL_GAP : float = 16.0

var _panel : ModReadoutPanel


## Never takes focus (Space must stay the commit key), then wires the click.
func _ready() -> void:
	focus_mode = Control.FOCUS_NONE
	pressed.connect(toggle.bind("click"))


## Tab toggles the panel from anywhere on the screen.
func _input(event: InputEvent) -> void:
	if event is InputEventKey and event.pressed and not event.echo and event.keycode == KEY_TAB:
		toggle("tab")
		get_viewport().set_input_as_handled()


# Built lazily on the button's parent so it can grow up-left from just above the button.
## Opens the panel with a fresh readout (logging the opening, via "click" or "tab"), or closes it.
func toggle(via: String) -> void:
	if _panel == null:
		_panel = ModReadoutPanel.new()
		get_parent().add_child(_panel)
		_panel.anchor_left = 1.0
		_panel.anchor_top = 1.0
		_panel.anchor_right = 1.0
		_panel.anchor_bottom = 1.0
		_panel.grow_horizontal = Control.GROW_DIRECTION_BEGIN
		_panel.grow_vertical = Control.GROW_DIRECTION_BEGIN
		var right : float = offset_right
		var bottom : float = offset_top - PANEL_GAP
		_panel.offset_left = right
		_panel.offset_right = right
		_panel.offset_top = bottom
		_panel.offset_bottom = bottom
	_panel.toggle(readout())
	if _panel.visible:
		RunLog.record_mods_view("combat" if owner is CombatRework else "voyage", via,
			RunState.rooms_advanced, RunState.granted_list.size())


## One line per mod picked up this run: id, tier, and its description at that tier (base kit not listed).
static func readout() -> String:
	var lines : Array[String] = ["[b]mods this run[/b]"]
	if RunState.granted_list.is_empty():
		lines.append("none yet")
	for grant in RunState.granted_list:
		lines.append("%s  t%d — %s" % [grant.effect.title(), grant.tier, grant.effect.describe(grant.tier)])
	return "\n".join(lines)

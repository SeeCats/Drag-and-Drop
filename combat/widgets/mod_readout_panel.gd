extends PanelContainer
class_name ModReadoutPanel

# The run's mods list, opened by ModsButton (click or Tab).
# Dumb view: callers hand it finished BBCode, it never reads game state.

var _label : RichTextLabel


## Builds the dark backdrop + text label, hidden until toggled.
func _init() -> void:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0, 0, 0, 0.85)
	style.set_content_margin_all(12)
	add_theme_stylebox_override("panel", style)
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	_label = RichTextLabel.new()
	_label.bbcode_enabled = true
	_label.fit_content = true
	_label.custom_minimum_size = Vector2(560, 0)
	_label.add_theme_font_size_override("normal_font_size", 26)
	_label.add_theme_font_size_override("bold_font_size", 26)
	_label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_label)
	hide()


## Shows the panel with the given BBCode readout, or hides it when already open.
func toggle(readout: String) -> void:
	if visible:
		hide()
		return
	_label.text = readout
	show()

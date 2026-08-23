extends PanelContainer
class_name ModReadoutPanel

# Tab-toggled debug overlay listing current mods; a proper menu-button surface replaces this later.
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
	_label.custom_minimum_size = Vector2(380, 0)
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

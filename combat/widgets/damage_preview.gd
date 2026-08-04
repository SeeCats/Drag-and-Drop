@tool
extends RichLabel
class_name DamagePreview

# Player's projected-damage readout in the knob: DEAL header, number, subtext line.
var value: String:
	set(new_value):
		value = new_value
		_queue_refresh()
var subtext: String:
	set(new_value):
		subtext = new_value
		_queue_refresh()

var _pending: bool = false

## Schedules one deferred render per frame, so value + subtext coalesce into a single rebuild.
func _queue_refresh() -> void:
	if _pending:
		return
	_pending = true
	set_deal.call_deferred()

## Renders the three stacked lines from the current value and subtext.
func set_deal() -> void:
	_pending = false
	text = "[center][font_size=13]DEAL[/font_size][/center]\n[center][font_size=30]%s[/font_size][/center]\n[center][font_size=13]%s[/font_size][/center]" % [value, subtext]

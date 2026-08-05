@tool
extends VBoxContainer
class_name DiceSlot

# One player roll slot: a framed die (value + element) with a role/subtext label below.
# DUMB VIEW — the controller pushes value/element/subtext in; input hit-testing is rect-based in TrayInput (no hover state here).


@export var role : Rollables.RollIndex = Rollables.RollIndex.BASE :
	set(value):
		role = value
		_refresh_label()

@export var element : Rollables.Element = Rollables.Element.RED :
	set(value):
		element = value
		if dice:
			dice.element = value

@onready var slot : PanelContainer = $Slot
@onready var dice : Dice = $Slot/DiceHolder/Dice
@onready var slot_label : RichLabel = $SlotLabel
@onready var subtext_label : RichLabel = $SubtextLabel

var _subtext : String = ""         # detail line under the role name ("3/hit", "x3 hits"...)

## Pushes the authored element into the die and paints the label.
func _ready() -> void:
	if dice:
		dice.element = element
	_refresh_label()

# --- dumb setters the controller calls ---
## Shows the die face value.
func set_value(v: int) -> void:
	if dice:
		dice.face_value = v

## Shows the die face as a hidden gamble ("?") until commit reveals it.
func set_unknown() -> void:
	if dice:
		dice.fake_roll()

## Re-tints the die to an element.
func set_element(e: Rollables.Element) -> void:
	element = e

## Sets the subtext line under the role name.
func set_subtext(text: String) -> void:
	_subtext = text
	_refresh_label()

# The slot's visible frame is the wrapping Outliner in the combat scene — this scene has no border of its own — so both marks delegate to the parent.
## Shine while this slot is a valid target (drag drop / second tap).
func set_highlight(on: bool) -> void:
	var frame := get_parent() as Outliner
	if frame:
		frame.set_highlight(on)


## Steady "chosen" mark for the first tap of a swap.
func set_selected(on: bool) -> void:
	var frame := get_parent() as Outliner
	if frame:
		frame.set_selected(on)

# --- internal ---
## Repaints the role label (above the die) and the subtext label (below it).
func _refresh_label() -> void:
	if slot_label:
		slot_label.text = "[center]%s[/center]" % _role_name(role)
	if subtext_label:
		subtext_label.text = "[center]%s[/center]" % _subtext

## Role enum → its display name.
func _role_name(r: int) -> String:
	match r:
		Rollables.RollIndex.BASE: return "Base"
		Rollables.RollIndex.MULT: return "Mult"
		Rollables.RollIndex.ANTI: return "Anti"
		_: return ""

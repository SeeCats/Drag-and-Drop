@tool
extends VBoxContainer
class_name DiceSlot

# One player roll slot: a framed die (value + element) with a role/subtext label below.
# DUMB VIEW — the controller pushes value/element/subtext in; input hit-testing is rect-based in TrayInput (no hover state here).


@export var role : Rollables.RollIndex = Rollables.RollIndex.BASE :
	set(value):
		role = value
		_refresh_label()
		_push_badge_glow()

@export var element : Rollables.Element = Rollables.Element.RED :
	set(value):
		element = value
		if dice:
			dice.element = value
		_push_badge_glow()
@onready var slot_icon: TokenIcon = %SlotIcon
@onready var dice_icon: TokenIcon = %DiceIcon



var slot_token : Token:
	set(new_value):
		slot_token = new_value
		if slot_token:
			%SlotIcon.apply_token(new_value)
		
		
var dice_token : Token:
	set(new_value):
		dice_token = new_value
		if dice_icon:
			%DiceIcon.apply_token(new_value)



# Preloaded script (not the autoload) so the constants work in @tool editor context.
const SWATCH := preload("res://Globals/swatch.gd")

@onready var slot : PanelContainer = $Slot
@onready var dice : Dice = $Slot/DiceHolder/Dice
@onready var slot_label : RichLabel = $SlotLabel
@onready var subtext_label : RichLabel = $SubtextLabel

var _subtext : String = ""         # detail line under the role name ("3/hit", "x3 hits"...)

## Pushes the authored element into the die, paints the label, and tints the wrapping frame.
func _ready() -> void:
	if dice:
		dice.element = element
	_refresh_label()
	_push_frame_color()
	_push_badge_glow()


## Tints the wrapping Outliner's border to this slot's role neon (dimmed for furniture).
func _push_frame_color() -> void:
	var frame := get_parent() as Outliner
	if frame:
		frame.set_frame_color(SWATCH.frame_tone(SWATCH.NEON_COLOR[role]))


# Node-name contract: "DiceIcon" = the traveling badge (element hue), "SlotIcon" = the furniture badge (column hue).
## Pushes halo hues to hosted token icons (dumb views never read game state).
func _push_badge_glow() -> void:
	if dice:
		@warning_ignore("shadowed_variable")
		var dice_icon := dice.get_node_or_null("DiceIcon")
		if dice_icon is TokenIcon:
			dice_icon.glow_color = SWATCH.NEON_COLOR[element]
	@warning_ignore("shadowed_variable")
	var slot_icon := find_child("SlotIcon", true, false)
	if slot_icon is TokenIcon:
		slot_icon.glow_color = SWATCH.NEON_COLOR[role]

# --- dumb setters the controller calls ---
## Shows the die face value.
func set_value(v: int) -> void:
	if dice:
		dice.face_value = v

## Shows the die face as a hidden gamble ("?") until commit reveals it.
func set_unknown() -> void:
	if dice:
		dice.fake_roll()


## Shows a token-decorated face ("4+", "3→6") over the raw value.
func set_value_text(t: String) -> void:
	if dice:
		dice.show_face_text(t)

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
## Repaints the role label (above the die, tinted its home neon) and the subtext label (below it).
func _refresh_label() -> void:
	if slot_label:
		var tint : Color = SWATCH.text_neon(role)
		slot_label.text = "[center][color=%s]%s[/color][/center]" % [tint.to_html(), _role_name(role)]
	if subtext_label:
		subtext_label.text = "[center]%s[/center]" % _subtext

## Role enum → its display name.
func _role_name(r: int) -> String:
	match r:
		Rollables.RollIndex.BASE: return "Base"
		Rollables.RollIndex.MULT: return "Mult"
		Rollables.RollIndex.ANTI: return "Anti"
		_: return ""

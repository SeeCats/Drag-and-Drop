extends Node
class_name TrayInput

# Turns tray gestures into controller intents — two verbs, two gestures:
#   swap   = tap one die, then tap another (first-tapped lands on the second + rerolls)
#   rotate = drag a die onto another slot (the row cycles so the dragged die lands there)

@onready var controller : CombatRework = owner as CombatRework
@onready var slot_list : Array[DiceSlot] = [%BaseSlot, %MultSlot, %AntiSlot]

@export var drag_threshold : float = 12.0   # px of travel before a press becomes a drag

var _pressed : int = -1        # slot under the current press; -1 = none
var _press_pos : Vector2
var _dragging : bool = false
var _selected : int = -1       # first tap of a staged swap; -1 = none


# The one-move-per-turn rule lives on the controller (`move_done`) — input only asks.
## Wires the cancel button and the per-planning-phase reset.
func _ready() -> void:
	var cancel_button : Button = %CancelButton
	cancel_button.pressed.connect(_clear_selection)
	CombatState.state_changed.connect(_on_state_changed)


# (Today only commit can end planning, but a future effect-driven turn end would otherwise leak a grabbed die.)
## New planning phase → clear stale selection; leaving planning → abort any gesture in flight.
func _on_state_changed(_from, to) -> void:
	if to == CombatState.State.PLAYER_PLANNING:
		_clear_selection()
	else:
		_abort_gesture()


## Drops an in-flight gesture: un-grabs the die, clears marks, forgets the press.
func _abort_gesture() -> void:
	if _dragging and _pressed != -1:
		slot_list[_pressed].dice.swapping = false
	_dragging = false
	_pressed = -1
	_clear_selection()


# Motion past drag_threshold promotes a held press into a drag.
## Routes presses, releases, and motion to the gesture handlers.
func _input(event: InputEvent) -> void:
	if CombatState.current_state != CombatState.State.PLAYER_PLANNING:
		return
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			_press()
		else:
			_release()
	elif event is InputEventMouseMotion and _pressed != -1 and not _dragging:
		if _mouse().distance_to(_press_pos) >= drag_threshold:
			_begin_drag()


# Empty space clears a staged tap.
## Remembers the slot under the press.
func _press() -> void:
	if controller.move_done:
		return
	_press_pos = _mouse()
	_pressed = _slot_at(_press_pos)
	if _pressed == -1:
		_clear_selection()


# Supersedes a staged tap.
## Promotes the held press into a drag (rotate gesture).
func _begin_drag() -> void:
	_dragging = true
	_clear_selection()
	slot_list[_pressed].dice.swapping = true
	for i in slot_list.size():
		slot_list[i].set_highlight(i != _pressed)   # shine the drop targets


## Finishes a drag (rotate onto the hovered slot) or counts the press as a tap.
func _release() -> void:
	if _pressed == -1:
		return
	if _dragging:
		for slot in slot_list:
			slot.set_highlight(false)
		slot_list[_pressed].dice.swapping = false
		var tgt : int = _slot_at(_mouse())
		if tgt != -1 and tgt != _pressed:
			controller.request_rotate_to(_pressed, tgt, _mouse())
		_dragging = false
	else:
		_tap(_pressed)
	_pressed = -1


# First tap selects (steady border) and shines the valid partners; tapping the selected die deselects.
## Tap flow: select on the first tap, swap on the second.
func _tap(slot: int) -> void:
	if _selected == -1:
		if not controller.can_swap():   # gate dispatch; the owner narrates + logs denials
			return
		_selected = slot
		slot_list[slot].set_selected(true)
		for i in slot_list.size():
			if i != slot:
				slot_list[i].set_highlight(true)
	elif _selected == slot:
		_clear_selection()
	else:
		var first : int = _selected
		_clear_selection()
		controller.request_swap(first, slot)


## Clears the staged tap and all slot marks.
func _clear_selection() -> void:
	_selected = -1
	for slot in slot_list:
		slot.set_selected(false)
		slot.set_highlight(false)


# Rect hit-test on raw coordinates — hover signals proved unreliable (an overlay control can eat mouse_entered, and TrayInput reads raw _input anyway).
## Index of the slot whose framed zone contains the point, or -1.
func _slot_at(point: Vector2) -> int:
	for i in slot_list.size():
		var zone : Control = slot_list[i].get_parent() as Control
		if zone == null:
			zone = slot_list[i]
		if zone.get_global_rect().has_point(point):
			return i
	return -1


## Global mouse position (borrowed from a CanvasItem — plain Nodes don't have one).
func _mouse() -> Vector2:
	return slot_list[0].get_global_mouse_position()

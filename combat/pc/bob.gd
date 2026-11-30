@tool
extends Node2D
class_name BobRig

# Idle float: eases position.y through a -amplitude sine (ui-spec v3 §4). Phase staggers siblings.

@export var animate : bool = true
@export_range(1.0, 15.0) var period : float = 8.5
@export_range(0.0, 20.0) var amplitude : float = 6.0
## seconds into the cycle this rig starts at (stagger siblings so they never sync)
@export_range(0.0, 15.0) var phase : float = 0.0

var _time : float = 0.0


## Advances the bob; rests at 0 when off.
func _process(delta: float) -> void:
	if not animate:
		position.y = 0.0
		return
	_time += delta
	position.y = -amplitude * (sin(TAU * (_time + phase) / period) * 0.5 + 0.5)

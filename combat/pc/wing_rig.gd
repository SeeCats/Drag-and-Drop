@tool
extends Node2D
class_name WingRig

# Minimal flap: the wing folds about the vertical line through this node — scale.x = cos θ,
# the 2D projection of a plane rotating on the screen's y axis. Tilt the whole wing by
# setting this node's ROTATION in the editor (Godot applies rotation outside scale, so the
# fold rides the tilt for free). The script only ever touches scale.x.

## master switch — off = wing rests fully spread, editor and game alike
@export var animate : bool = false
@export_range(0.0, 4.0) var flap_hz : float = 0.5
## how far the wing folds at the deepest point of the beat (0 = rigid, 1 = edge-on)
@export_range(0.0, 1.0) var fold_depth : float = 0.45
## beat offset in radians — ~0.3 on a far wing reads as follow-through lag
@export_range(0.0, 6.2832) var phase : float = 0.0
## OPTIONAL fold-progress shaping: x = beat position 0..1 (one full cycle), y = fold amount 0..1.
## Draw it in the inspector's curve editor; empty = the default sine. This is the tinkering surface.
@export var flap_curve : Curve

var _time : float = 0.0


## Advances the beat; fold = cos of the swept angle (fast near edge-on, slow near spread).
func _process(delta: float) -> void:
	if not animate:
		scale = Vector2.ONE
		return
	_time += delta
	var beat : float = fposmod(_time * flap_hz + phase / TAU, 1.0)   # 0..1, one cycle
	var progress : float
	if flap_curve:
		progress = clampf(flap_curve.sample(beat), 0.0, 1.0)
	else:
		progress = sin(TAU * beat) * 0.5 + 0.5
	scale.x = cos(progress * acos(1.0 - fold_depth))

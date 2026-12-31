extends Control
class_name GearStar

# A gear piece's icon (owner 12-31): a star drawn from a seed, so a piece always draws the same star.
# Shape: 4–9 points, inner radius 0.28–0.6 of the outer, a random turn, and a small jitter on each vertex's angle and length.
# Drawn as neon line art: a wide faint stroke under a thin bright one.

## the text the star is drawn from (the gear's name)
@export var star_seed : String = "":
	set(value):
		star_seed = value
		_point_list = _star_points(value)
		queue_redraw()
## the stroke colour (the prefix token's colour)
@export var color : Color = Color.WHITE:
	set(value):
		color = value
		queue_redraw()

## the star's vertices on a unit circle (outer and inner alternating)
var _point_list : PackedVector2Array = PackedVector2Array()


## Draws the star scaled to this control.
func _draw() -> void:
	if _point_list.is_empty():
		return
	var radius : float = minf(size.x, size.y) * 0.42
	var outline := PackedVector2Array()
	for point in _point_list:
		outline.append(size / 2.0 + point * radius)
	outline.append(outline[0])
	draw_polyline(outline, Color(color, 0.25), 8.0, true)
	draw_polyline(outline, color.lightened(0.25), 2.5, true)


## The seeded star's vertices on a unit circle.
static func _star_points(seed_text: String) -> PackedVector2Array:
	var rng := RandomNumberGenerator.new()
	rng.seed = hash(seed_text)
	var point_count : int = rng.randi_range(4, 9)
	var inner : float = rng.randf_range(0.28, 0.6)
	var turn : float = rng.randf_range(0.0, TAU)
	var step : float = PI / point_count
	var out := PackedVector2Array()
	for k in point_count * 2:
		var outer_vertex : bool = k % 2 == 0
		var length : float = (1.0 if outer_vertex else inner) * rng.randf_range(0.86, 1.0 if outer_vertex else 1.12)
		var angle : float = turn + k * step + rng.randf_range(-0.18, 0.18) * step
		out.append(Vector2.from_angle(angle) * length)
	return out

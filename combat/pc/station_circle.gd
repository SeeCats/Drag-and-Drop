@tool
extends Node2D
class_name StationCircle

# One station's floor ellipse — furniture, stroke only (ui-spec v2 §1/§2).

@export var radii : Vector2 = Vector2(78, 17) :
	set(value):
		radii = value
		queue_redraw()

@export var color : Color = Color(1, 0, 1, 0.65) :
	set(value):
		color = value
		queue_redraw()

@export var line_width : float = 1.5 :
	set(value):
		line_width = value
		queue_redraw()


## Draws the ellipse as a squashed circle arc.
func _draw() -> void:
	if radii.x <= 0.0:
		return
	draw_set_transform(Vector2.ZERO, 0.0, Vector2(1.0, radii.y / radii.x))
	draw_arc(Vector2.ZERO, radii.x, 0.0, TAU, 64, color, line_width, true)

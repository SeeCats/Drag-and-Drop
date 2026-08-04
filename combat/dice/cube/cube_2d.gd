@tool
extends Node2D
class_name Cube

# 2D wireframe shape with simulated 3D rotation.
#
# The shape itself (corners, edges, faces) lives in a WireShape resource, so this one script can render any convex-ish 3D outline — cubes, tetrahedra, monsters, items — just by swapping the .tres in the inspector.
#
# Rendering layers, bottom to top:
#   1. face fills (one Polygon2D per face)
#   2. halo lines (wide, soft outer glow per edge)
#   3. core lines (thin bright filament per edge)
#
# All three layers project from the SAME rotated 3D corners every frame, so they stay locked together no matter the rotation.

@export var rotation_period : float = 500.0          # seconds per full rotation
@export var rotation_axis : Vector3 = Vector3(0.5, 1.5, 0.707)
@export var euler_offset : Vector3 = Vector3(45, 45, 45)
var rotation_true : bool = true

# Camera: each cube uses its own camera_distance and focal_length (exported below).
# A shared-camera variant via the View autoload was tried but reverted — see _project().

# ---- Shape ---------------------------------------------------------------------------------------
# Swap this .tres to render a different wireframe.
# Setter rebuilds the Line2Ds / Polygon2Ds because the new shape may have a different edge or face count.
@export var shape : WireShape :
	set(value):
		shape = value
		_rebuild_layers()

# ---- Face fill -----------------------------------------------------------------------------------
# Shared tint applied to every face.
# Keep alpha low (~0.1–0.3) so overlapping faces stack into a translucent volumetric look instead of a flat blob.
@export var fill_color : Color = Color(0, 1, 1, 0.5) :
	set(value):
		fill_color = value
		for poly in _face_poly_list:
			poly.color = fill_color

# ---- Halo + core line layers ---------------------------------------------------------------------
# Drag two PNGs onto the texture slots.
# Halo is the wider, softer outer glow; core is the bright thin filament drawn on top; either may be left empty.
# Color is multiplied with the texture pixels.

@export var halo_texture : Texture2D :
	set(value):
		halo_texture = value
		_apply_layer(_halo_line_list, halo_texture, halo_width, halo_color)

@export var halo_width : float = 40.0 :
	set(value):
		halo_width = value
		_apply_layer(_halo_line_list, halo_texture, halo_width, halo_color)

@export var halo_color : Color = Color.WHITE :
	set(value):
		halo_color = value
		_apply_layer(_halo_line_list, halo_texture, halo_width, halo_color)

@export var core_texture : Texture2D :
	set(value):
		core_texture = value
		_apply_layer(_core_line_list, core_texture, core_width, core_color)

@export var core_width : float = 12.0 :
	set(value):
		core_width = value
		_apply_layer(_core_line_list, core_texture, core_width, core_color)

@export var core_color : Color = Color.WHITE :
	set(value):
		core_color = value
		_apply_layer(_core_line_list, core_texture, core_width, core_color)

# ---- Internal child arrays ----------------------------------------------------------------------
var _face_poly_list : Array[Polygon2D] = []
var _halo_line_list : Array[Line2D] = []
var _core_line_list : Array[Line2D] = []
var _angle : float = 0.0

# ---camera-----------------------------------
@export var camera_distance : float = 4
@export var focal_length : float = 450

## Builds the render layers on entry.
func _ready() -> void:
	_rebuild_layers()


# Spawn order matters: children render in list order, so fills go first (bottom), then ALL halos, then ALL cores.
# Spawning all halos before any core also prevents joint "pinching" at edge corners.
## Frees and respawns the fill/halo/core children for the current shape.
func _rebuild_layers() -> void:
	for poly in _face_poly_list: poly.queue_free()
	for line in _halo_line_list: line.queue_free()
	for line in _core_line_list: line.queue_free()
	_face_poly_list.clear()
	_halo_line_list.clear()
	_core_line_list.clear()
	if shape == null:
		return
	for _face in shape.face_list:
		_face_poly_list.append(_make_polygon())
	for _edge in shape.edge_list:
		_halo_line_list.append(_make_line())
	for _edge in shape.edge_list:
		_core_line_list.append(_make_line())
	_apply_layer(_halo_line_list, halo_texture, halo_width, halo_color)
	_apply_layer(_core_line_list, core_texture, core_width, core_color)


## Polygon2D factory.
func _make_polygon() -> Polygon2D:
	var poly := Polygon2D.new()
	poly.color = fill_color
	add_child(poly, false, Node.INTERNAL_MODE_BACK)
	return poly


## Line2D factory — keeps the Line2D defaults in one place.
func _make_line() -> Line2D:
	var line := Line2D.new()
	line.joint_mode = Line2D.LINE_JOINT_ROUND
	line.begin_cap_mode = Line2D.LINE_CAP_ROUND
	line.end_cap_mode = Line2D.LINE_CAP_ROUND
	line.texture_mode = Line2D.LINE_TEXTURE_STRETCH
	add_child(line, false, Node.INTERNAL_MODE_BACK)
	return line


# Called from _rebuild_layers and from each @export setter so inspector edits update live.
## Pushes texture + width + color onto every line in one layer.
func _apply_layer(lines: Array[Line2D], texture: Texture2D, width: float, color: Color) -> void:
	for line in lines:
		line.texture = texture
		line.width = width
		line.default_color = color


## Rotates, projects, and feeds every corner into the three layers each frame.
func _process(delta: float) -> void:
	if shape == null:
		return

	_angle += TAU / rotation_period * delta * (rotation_true as float)

	# Guard: Basis(axis, angle) errors if axis is a zero vector.
	# Skip the frame instead of spamming the output (happens when an instance has a legacy zero rotation_axis serialized from before the const→@export migration).
	if rotation_axis.is_zero_approx():
		return

	# Build the rotation as a Basis (3x3 matrix) once per frame, then apply it to each corner.
	# Basis(axis, angle) is Godot's built-in axis-angle constructor.
	var euler_basis := Basis.from_euler(euler_offset * PI / 180.0)
	var rotation_basis := Basis(rotation_axis.normalized(), _angle)

	# Step 1: rotate + project every corner once.
	# euler_basis pre-rotates the raw corners into the desired resting orientation, then rotation_basis spins that pre-rotated shape around rotation_axis.
	var projected : Array[Vector2] = []
	for corner in shape.corner_list:
		projected.append(_project(rotation_basis * (euler_basis * corner)))

	# Step 2: feed projected points into the fill polygons (one per face).
	for i in shape.face_list.size():
		var face_indices := shape.face_list[i]
		var face_points := PackedVector2Array()
		for idx in face_indices:
			face_points.append(projected[idx])
		_face_poly_list[i].polygon = face_points

	# Step 3: feed the same two endpoints into both the halo and core line for each edge — they share geometry, only width/texture differs.
	for i in shape.edge_list.size():
		var edge := shape.edge_list[i]
		var points := PackedVector2Array([projected[edge.x], projected[edge.y]])
		_halo_line_list[i].points = points
		_core_line_list[i].points = points


# Perspective projection: 3D corner offset → 2D pixel offset from this Node2D's origin.
# Per-cube pinhole — each cube projects around its own center, so a cube placed anywhere on screen renders cleanly there.
# (The shared-camera variant — using View.camera_position as a common vanishing point — pushed off-anchor cubes off the screen, so it was reverted; View.camera_position is still defined for a future second attempt.)
#
# Math:
#   depth  = camera_distance - corner.z         # distance in front of pinhole
#   return = (corner.x, -corner.y) * focal_length / depth   # flip Y: world-up → screen-down
## Perspective projection: 3D corner offset → 2D pixel offset from this node's origin.
func _project(corner: Vector3) -> Vector2:
	var depth : float = camera_distance - corner.z
	if depth < 0.1:
		depth = 0.1   # clamp if a corner ever passes through the camera plane
	return Vector2(corner.x, -corner.y) * focal_length / depth


# Lets the die be sized by its container instead of by fixed focal_length/camera_distance.
# natural is the largest projected corner at rest; scaling by wanted/natural keeps the line widths proportional too (Node2D scale multiplies geometry AND width).
## Scales the cube so its rest silhouette fits a box of `diameter` px.
func fit_to(diameter: float) -> void:
	if shape == null or shape.corner_list.is_empty():
		return
	var natural := _natural_radius()
	if natural <= 0.0:
		return
	var k := (diameter * 0.5) / natural
	scale = Vector2(k, k)


## The largest projected corner distance at rest orientation.
func _natural_radius() -> float:
	var euler_basis := Basis.from_euler(euler_offset * PI / 180.0)
	var r := 0.0
	for corner in shape.corner_list:
		r = max(r, _project(euler_basis * corner).length())
	return r

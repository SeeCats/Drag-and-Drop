extends Resource
class_name WireShape

# A 3D wireframe shape definition that Cube renders.
#
# corner_list : 3D vertex positions (unit-ish — Cube projects them with focal_length).
# edge_list : pairs of corner indices, one Line2D drawn per pair.
# face_list : ordered corner indices forming a convex polygon, one Polygon2D drawn per face.
#
# Faces should be listed in a consistent winding.
# Winding doesn't affect Polygon2D rendering, but matters later if you add backface culling or normals.

@export var corner_list : Array[Vector3] = []
@export var edge_list : Array[Vector2i] = []
@export var face_list : Array[PackedInt32Array] = []

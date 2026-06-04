class_name Block extends Resource

var _outer_bounds:PackedVector2Array;

func _init() -> void:
	_outer_bounds = PackedVector2Array();

func add_point(pos:Vector3) -> void:
	_outer_bounds.append(Vector2(pos.x, pos.z))

func contains_point(point:Vector2) -> bool:
	return Geometry2D.is_point_in_polygon(point, _outer_bounds)

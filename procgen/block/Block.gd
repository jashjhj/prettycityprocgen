class_name Block extends Resource

## X and z coordinates (stored in .x and .y, respectively)
var _outer_bounds:PackedVector2Array;
var edge_roadnodes:Array[int]

func _init() -> void:
	_outer_bounds = PackedVector2Array();

func add_point(pos:Vector3) -> void:
	_outer_bounds.append(Vector2(pos.x, pos.z))

## For use by to parent network
func add_edge_roadnode(index:int) -> void:
	edge_roadnodes.append(index)

## IF the point is within the bounds of said block
func contains_point(point:Vector2) -> bool:
	return Geometry2D.is_point_in_polygon(point, _outer_bounds)

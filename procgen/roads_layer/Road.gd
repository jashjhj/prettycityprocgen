class_name Road extends Resource;
## These lwk cant curve because the maths is too heavy, too big a scope

var _start_pos:Vector3
var _end_pos:Vector3
var _start_width:float;
var _end_width:float;
var name:String;

func _init(from:Vector3, to:Vector3, from_width:float = 5.0, to_width:float = 5.0) -> void:
	_start_pos = from
	_end_pos = to

	_start_width = from_width
	_end_width = to_width



## Offset from 0->1
func width_at(offset:float):
	var width:float = lerpf(_start_width,_end_width,offset)
	return width





## Get direction vector from start to end
func get_dir(normalised = true) -> Vector3:
	if(normalised):
		return (get_end() - get_start()).normalized()
	else:
		return get_end() - get_start()
func get_dir_from(start:Vector3, normalised=true) -> Vector3:
	if(start ==_start_pos):
		return get_dir(normalised)
	if(start == _end_pos):
		return -get_dir(normalised) # minus minus becasue -z is forwarsd but were going backwards
	else:
		push_error("Invalid node_pos to be requesting a direction in the road")
		return Vector3.ZERO

func length() -> float:
	return get_end().distance_to(get_start())
func length_squared() -> float:
	return get_start().distance_squared_to(get_end())

## Squishes line along XZ to test for intersection, and returns either empty array or the pair of intersecting coords (the Y-coords may not match.
## The first coord is that of The objects road, the second is that of the arg's
func has_intersection_with(offending_road:Road) -> Array[Vector3]:
	var intersect = Geometry2D.line_intersects_line(flatten_pos(get_start()), flatten_pos(get_dir(false)), flatten_pos(offending_road.get_start()), flatten_pos(offending_road.get_dir(false)))
	if(intersect == null):
		return []
	
	var unflattened_intersect := unflatten_pos(intersect)
	if !is_point_within_length(unflattened_intersect) or !offending_road.is_point_within_length(unflattened_intersect): # Checks its real true frfr
		return []
	else:
		return [unflattened_intersect, offending_road.unflatten_pos(intersect)] # returns where they intersect, or at least should

## Super Generic
func flatten_pos(a:Vector3) -> Vector2:
	return Vector2(a.x, a.z)

## puts what the correct y-value would be if a 2d point was on the line.
func unflatten_pos(a:Vector2) -> Vector3:
	var along:float = (a-flatten_pos(get_start())).dot(flatten_pos(get_dir()))
	return Vector3(a.x, get_start().y + (along*get_dir().y), a.y)

## Check that a point is neither ahead of or behind te road. Does not check whether it is too far left or right/ actually not on the line. BTW squishes onto XZ for calculation
func is_point_within_length(pos:Vector3) -> bool:
	var along = get_offset(pos, true)
	return along >= 0 and along <= 1


##Start is one of the nodes at either end.
func pos_along_road_from(start:Vector3, distance:float) -> Vector3:
	if(start == _start_pos):
		return _start_pos + get_dir() * distance
	if(start == _end_pos):
		return _end_pos - get_dir() * distance
	else:
		push_error("Invalid node_pos to be requesting a distance_from in the road")
		return Vector3.ZERO

func pos_along_from_start(distance:float) -> Vector3:
	return _start_pos + get_dir() * distance

## Returns the offset along the line from a point as a float, either normalsied from 0-1 or in length of road, from the start along the road.
## THe function automatically flattens to xz to give a better along value.
func get_offset(pos:Vector3, normalised:bool = true) -> float:
	var along:float = (flatten_pos(pos)-flatten_pos(get_start())).dot(flatten_pos(get_dir()))
	if(normalised):
		along /= length()
	return along

func get_width_by(pos:Vector3) -> float:
	return width_at(get_offset(pos, true))

func get_other_end(start:Vector3) -> Vector3:
	if(start == _start_pos):
		return _end_pos
	if(start == _end_pos):
		return _start_pos
	
	push_error("Invalid node_pos to be requesting a get_other_end() from")
	return Vector3.ZERO

func _set_start(new:Vector3) -> void:
	_start_pos = new
func _set_end(new:Vector3) -> void:
	_end_pos = new

func get_start() -> Vector3:
	return _start_pos

func get_end() -> Vector3:
	return _end_pos

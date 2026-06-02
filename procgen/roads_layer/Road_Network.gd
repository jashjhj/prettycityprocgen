class_name Road_Network extends Resource

var points:Array[Vector3];
var _roads:Array[Road]
var blocks:Array[Block];

##returns the splice's position
func splice(curve_index:int, pos:Vector3) -> Vector3:
	if(!curve_index < len(_roads)): push_error("Attempted to splice road at index too high, where no road exists"); return Vector3.ZERO
	var splice_curve: Road = _roads.pop_at(curve_index)
	var splice_offset:float = splice_curve.curve.get_closest_offset(pos)
	var splice_pos := splice_curve.curve.sample_baked(splice_offset); # samples curve as close to pos as possible.
	
	add_road(splice_curve.curve.get_point_position(0), splice_pos, splice_curve.start_width, splice_curve.width_at(splice_offset), splice_curve.curve.get_point_out(0), Vector3.ZERO)
	add_road(splice_pos, splice_curve.curve.get_point_position(1), splice_curve.width_at(splice_offset),  splice_curve.end_width, Vector3.ZERO, splice_curve.curve.get_point_out(1))
	
	return splice_pos

func add_road(from:Vector3, to:Vector3, from_width:float = 5.0, to_width:float = 5.0, from_dir:Vector3 = Vector3.ZERO, to_dir:Vector3 = Vector3.ZERO):
	var new_road:Road = Road.new();
	new_road.curve.add_point(from, Vector3.ZERO, from_dir);
	new_road.curve.add_point(to, to_dir, Vector3.ZERO);
	
	new_road.start_width = from_width;
	new_road.end_width = to_width;
	
	if !points.has(from):
		points.append(from)
	if !points.has(to):
		points.append(to)
	
	_roads.append(new_road)

func get_closest_point_to(pos:Vector3):
	if(len(points) == 0): push_error("Attempted to find closest point when there are no initialised points."); return
	var closest_point:Vector3;
	var distance_squared:float = INF
	for point in points:
		var dist := point.distance_squared_to(pos)
		if(dist < distance_squared):
			distance_squared = dist
			closest_point = point
	return closest_point

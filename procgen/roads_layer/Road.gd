class_name Road extends Resource;

var _curve:Curve3D;
var start_width:float;
var end_width:float;
var name:String;

func _init(from:Vector3, to:Vector3, from_width:float = 5.0, to_width:float = 5.0, from_dir:Vector3 = Vector3.ZERO, to_dir:Vector3 = Vector3.ZERO) -> void:
	_curve = Curve3D.new();
	
	_curve.add_point(from, Vector3.ZERO, from_dir)
	_curve.add_point(to, to_dir, Vector3.ZERO)
	start_width = from_width
	end_width = to_width




func width_at(offset:float):
	return lerpf(start_width,end_width,offset)




##Start is one of the nodes at either end. distance is how far along the curve from this start to measure. Start is relevant as its from that POV.
func direction_from(start:Vector3, distance:float = 0) -> Vector3:
	if(start == _curve.get_point_position(0)):
		return -_curve.sample_baked_with_rotation(0 + distance).basis.z
	if(start == _curve.get_point_position(1)):
		return _curve.sample_baked_with_rotation(_curve.get_baked_length() - distance).basis.z # minus minus becasue -z is forwarsd but were going backwards
	else:
		push_error("Invalid node_pos to be requesting a direction in the road")
		return Vector3.ZERO

func get_other_end(start:Vector3) -> Vector3:
	if(start == _curve.get_point_position(0)):
		return _curve.get_point_position(1)
	if(start == _curve.get_point_position(1)):
		return _curve.get_point_position(0)
	
	push_error("Invalid node_pos to be requesting a get_other_end() from")
	return Vector3.ZERO

func get_start() -> Vector3:
	return _curve.get_point_position(0)

func get_end() -> Vector3:
	return _curve.get_point_position(1)

func length() -> float:
	return _curve.get_baked_length()


##Start is one of the nodes at either end.
func distance_from(start:Vector3, distance:float):
	if(start == _curve.get_point_position(0)):
		return _curve.sample_baked(distance)
	if(start == _curve.get_point_position(1)):
		return _curve.sample_baked(_curve.get_baked_length() - distance)
	else:
		push_error("Invalid node_pos to be requesting a distance_from in the road")
		return Vector3.ZERO

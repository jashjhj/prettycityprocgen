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

func direction_from(node_pos:Vector3):
	#return -curve.sample_baked_with_rotation(curve.get_closest_offset(node_pos)).basis.z
	#print_debug(curve.get_point_position(0), " <0   1> ", curve.get_point_position(1))
	return _curve.get_point_position(1) - _curve.get_point_position(0)
	if(node_pos == _curve.get_point_position(0)):
		return _curve.sample_baked_with_rotation(0).basis.z
	if(node_pos == _curve.get_point_position(1)):
		return _curve.sample_baked_with_rotation(_curve.get_baked_length()).basis.z
	else:
		push_error("Invalid node_pos to be requesting a direction in the road")
		return Vector3.ZERO

func get_start() -> Vector3:
	return _curve.get_point_position(0)

func get_end() -> Vector3:
	return _curve.get_point_position(1)

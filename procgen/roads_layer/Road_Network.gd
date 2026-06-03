class_name Road_Network extends Resource

var _nodes:Array[Road_Node];
##This array's elements have onstant indices, if a road is removed it is set to null and reset.
var _roads:Array[Road]
var blocks:Array[Block];

##returns the splice's position
func splice(curve_index:int, pos:Vector3) -> Vector3:
	if(!curve_index < len(_roads)): push_error("Attempted to splice road at index too high, where no road exists"); return Vector3.ZERO
	var splice_curve: Road = _roads.get(curve_index)
	remove_road(curve_index);
	var splice_offset:float = splice_curve.curve.get_closest_offset(pos)
	var splice_pos := splice_curve.curve.sample_baked(splice_offset); # samples curve as close to pos as possible.
	
	add_road(splice_curve.curve.get_point_position(0), splice_pos, splice_curve.start_width, splice_curve.width_at(splice_offset), splice_curve.curve.get_point_out(0), Vector3.ZERO)
	add_road(splice_pos, splice_curve.curve.get_point_position(1), splice_curve.width_at(splice_offset),  splice_curve.end_width, Vector3.ZERO, splice_curve.curve.get_point_out(1))
	
	_nodes.append(Road_Node.new(splice_pos, [len(_roads)-1, len(_roads)-2]))
	
	return splice_pos

func remove_road(index:int) -> void:
	_roads[index] = null;
	for node in _nodes: # cleans up nodes connected to this road.
		var instance = node.connections.find(index)
		if instance != -1:
			node.connections.remove_at(instance);
		

func add_road(from:Vector3, to:Vector3, from_width:float = 5.0, to_width:float = 5.0, from_dir:Vector3 = Vector3.ZERO, to_dir:Vector3 = Vector3.ZERO):
	var new_road:Road = Road.new();
	new_road.curve.add_point(from, Vector3.ZERO, from_dir);
	new_road.curve.add_point(to, to_dir, Vector3.ZERO);
	
	new_road.start_width = from_width;
	new_road.end_width = to_width;
	
	var insert_pos:int = -1;
	for i in range(0, len(_roads)): # insert new road into first available space, otherwise append it.
		if(_roads[i] == null):
			_roads[i] = new_road;
			insert_pos = i
	if(insert_pos == -1): # if there wasnt room
		_roads.append(new_road)
		insert_pos = len(_roads)-1

	if !nodes_has(from): # add road nodes to list.
		_nodes.append(Road_Node.new(from, [insert_pos]))
	if !nodes_has(to):
		_nodes.append(Road_Node.new(to, [insert_pos]))

func nodes_has(pos:Vector3) -> bool:
	for node in _nodes:
		if node.pos == pos:
			return true
	return false

func get_closest_point_to(pos:Vector3):
	if(len(_nodes) == 0): push_error("Attempted to find closest point when there are no initialised points."); return
	var closest_point:Vector3;
	var distance_squared:float = INF
	for node in _nodes:
		var dist := node.pos.distance_squared_to(pos)
		if(dist < distance_squared):
			distance_squared = dist
			closest_point = node.pos
	return closest_point

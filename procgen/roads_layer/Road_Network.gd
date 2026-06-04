class_name Road_Network extends Resource

var nodes:Array[Road_Node];
##This array's elements have onstant indices, if a road is removed it is set to null and reset.
var roads:Array[Road]
var blocks:Array[Block];

var _pathfinder:AStar3D;

func _init() -> void:
	_pathfinder = AStar3D.new();



##returns the splice's position
func splice(curve_index:int, pos:Vector3) -> Road_Node:
	if(!curve_index < len(roads)): push_error("Attempted to splice road at index too high, where no road exists"); return null
	var to_splice: Road = roads.get(curve_index)
	if(to_splice == null): push_error("No Road at index ", curve_index);
	
	var splice_offset:float = to_splice._curve.get_closest_offset(pos) # Check its not at either end
	if(splice_offset == 0): return get_node_at(to_splice.get_start())
	if(splice_offset == to_splice.length()): return get_node_at(to_splice.get_end())
	
	remove_road(curve_index);
	var splice_pos:Vector3 = to_splice._curve.sample_baked(splice_offset); # samples curve as close to pos as possible.
	
	var road1 := Road.new(to_splice._curve.get_point_position(0), splice_pos, to_splice.start_width, to_splice.width_at(splice_offset), to_splice._curve.get_point_out(0), Vector3.ZERO)
	var road2 := Road.new(splice_pos, to_splice._curve.get_point_position(1), to_splice.width_at(splice_offset),   to_splice.end_width,  Vector3.ZERO,                      to_splice._curve.get_point_in(1))
	add_road(road1)
	add_road(road2)
	
	#add_node(splice_pos, [len(roads)-1, len(roads)-2])
	
	return get_node_at(splice_pos)




##Automatically adds relevant nodes also. Returns index of road.
func add_road(new_road:Road) -> int:
	
	var insert_pos:int = -1;
	for i in range(0, len(roads)): # insert new road into first available space, otherwise append it.
		if(roads[i] == null):
			roads[i] = new_road;
			insert_pos = i
	if(insert_pos == -1): # if there wasnt room
		roads.append(new_road)
		insert_pos = len(roads)-1
	
	
	add_node(new_road.get_start(), [insert_pos])
	add_node(new_road.get_end(), [insert_pos])
	
	return insert_pos



func remove_road(index:int) -> void:
	roads[index] = null;
	for node in nodes: # cleans up nodes connected to this road.
		var instance = node.connections.find(index)
		if instance != -1:
			node.connections.remove_at(instance);



##Adds node, considering overlap. Can use this to add conenctions to existing node. Returns index of node.
func add_node(pos:Vector3, connections:Array[int] = []) -> int:
	var node_index:int = nodes_find(pos)
	if node_index == -1: # needs to add new node
		
		for i in range(0, len(nodes)): # attempt to place in a gap caused by node deletion. otherwise, simply append it.
			if nodes[i] == null:
				nodes[i] = Road_Node.new(pos, connections);
				return i
		nodes.append(Road_Node.new(pos, connections));
		return len(nodes) - 1
	
	else: # needs to edit node by adding new connections
		for new_connection in connections:
			if !nodes[node_index].connections.has(new_connection):
				nodes[node_index].connections.append(new_connection)
				
		return node_index


##Should only be called when a node is solitary; not linked to anything
func remove_node(pos:Vector3) -> void:
	var index = nodes_find(pos)
	if(len(nodes[index].connections) != 0): push_error("Attempted to remove node which still had connections...")
	nodes[index] = null;



func nodes_has(pos:Vector3) -> bool:
	for node in nodes:
		if node.pos == pos:
			return true
	return false


func nodes_find(pos:Vector3) -> int:
	for i in range(0, len(nodes)):
		if nodes[i].pos == pos:
			return i
	return -1

##gets the index in the road array ofa  set road element.
func get_road_index(road:Road) -> int:
	for i in range(0, len(roads)):
		if roads[i] == road:
			return i
	return -1

##Returns its index. Finds the road segment in common between 2 nodes. Will only return the first it finds.
func get_road_connecting(node_1:Road_Node, node_2:Road_Node) -> int:
	for connection in node_1.connections:
		if(node_2.connections.has(connection)):
			return connection
	return -1

func get_node_at(pos:Vector3) -> Road_Node:
	for node in nodes:
		if node.pos == pos:
			return node;
	push_error("Could not find road node at position ", pos)
	
	return null

func get_closest_node_to(pos:Vector3):
	if(len(nodes) == 0): push_error("Attempted to find closest point when there are no initialised points."); return
	#var closest_point:Vector3;
	var closest_node:Road_Node
	var distance_squared:float = INF
	for node in nodes:
		var dist := node.pos.distance_squared_to(pos)
		if(dist < distance_squared):
			distance_squared = dist
			#closest_point = node.pos
			closest_node = node
	return closest_node

func get_closest_point_to(pos:Vector3):
	if(len(nodes) == 0): push_error("Attempted to find closest point when there are no initialised points."); return
	var closest_point:Vector3;
	var distance_squared:float = INF
	for node in nodes:
		var dist := node.pos.distance_squared_to(pos)
		if(dist < distance_squared):
			distance_squared = dist
			closest_point = node.pos
	return closest_point

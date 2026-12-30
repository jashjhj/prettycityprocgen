class_name Road_Network extends Resource

var nodes:Array[RoadNode];
##This array's elements have onstant indices, if a road is removed it is set to null and reset.
var roads:Array[Road]
var blocks:Array[Block];

## Not yet implemented
var _pathfinder:AStar3D;

func _init() -> void:
	_pathfinder = AStar3D.new();





##Automatically adds relevant nodes also. returns array of indices of appended roads as it may have performed intersections, where the road crosses others.
func add_road(new_road:Road) -> Array[int]:
	
	return [_append_road(new_road)]
	# First, it will check if it has to splice anything, doing so until desitnation is reached
	
	#
	#var out:Array[int] = []
	## Attempt at making it sort things first but it has to recalculate loads
	#var intersections := check_intersections(new_road);
	#var ordered_intersections :Array[Road] = []
	#
	#while len(intersections) > 0: # This sorts the intersections into closest to furthest
	#	var closest_intersection:Vector3 = Vector3.INF # used only to find the next one when
	#	var closest_intersecting_road:Road = null;
	#	var closest_intersection_i:int = -1
	#	var i:int = 0;
	#	print(len(intersections))
	#	while i < len(intersections):
	#		var intersects_at:Array[Vector3] = new_road.has_intersection_with(intersections[i])
	#		if intersects_at[0].distance_squared_to(new_road.get_start()) < closest_intersection.distance_squared_to(new_road.get_start()):
	#			if is_equal_approx(intersects_at[0].x, new_road.get_start().x) and is_equal_approx(intersects_at[0].z, new_road.get_start().z): # In case its at the start, this is not a worry.
	#				i += 1
	#				continue
	#			closest_intersection = intersects_at[0];
	#			closest_intersecting_road = intersections[i]
	#			closest_intersection_i = i
	#		i += 1
	#	
	#	intersections.remove_at(closest_intersection_i)
	#	if closest_intersecting_road != null: # if it si the only potential intersect(s) were those at the beginning coord/invalid
	#		ordered_intersections.append(closest_intersecting_road)
	#
	## Go through each of the inters3ections and splcie then add road section
	#var current_pos:Vector3 = new_road.get_start()
	#print(len(ordered_intersections))
	#for intersecting_rd in ordered_intersections:
	#	var intersect:Array[Vector3] = new_road.has_intersection_with(intersecting_rd)
	#	var delta_y:float = intersect[1].y - intersect[0].y # positive means that the preexisting road is above the current one
	#	
	#	# Assume it will js snap to the preexisting road:
	#	var insert_index:int = splice(roads_find(intersecting_rd), intersect[1]);
	#	var next_segment := Road.new(current_pos, intersect[1])
	#	#_append_road(next_segment)
	#	#current_pos = intersect[1]
	#	out.append(insert_index)
	#
	##Finals egemtn, finsihed intersections.
	##IF it met an intersection for the last seg
	#if is_equal_approx(current_pos.x, new_road.get_end().x) and is_equal_approx(current_pos.z, new_road.get_end().z):
	#	return out
	#
	#var next_segment := Road.new(current_pos, new_road.get_end()) # do final segment if requires(road heads into open space.
	#_append_road(next_segment)
	#out.append(nodes_find(new_road.get_end()))
	#
	#return out
	
	### LAST ATTEMPT END
	
	#while len(ordered_intersections) > 0:
	#	
	#	splice(get_road_index(ordered_intersections[i]), closest_intersection)
	#	var road_segment:Road = Road.new(current_pos, closest_intersection, new_road.width_at(new_road.get_offset(current_pos, true)), new_road.width_at(new_road.get_offset(closest_intersection, true)))
	#	_append_road(road_segment)
	#	current_pos = closest_intersection
	
	## final road section
	
	#while true:
	#	var intersections := check_intersections(new_road);
	#	
	#	## Set to the intersection result, where [0] is the itnesection along the new road and [1] is the intersection along the pre-existing road.
	#	var closest_intersection:Array[Vector3] = [Vector3.INF, new_road.get_end()] # set as such bc it uses [0] to compare and [1] to set, and if 1 isnt set its found its end.
	#	var road_to_intersect_next:Road = null
	#	for intersecting_road in intersections: # finds the first intersecting road, if any exist
	#		var intersects_at:Array[Vector3] = new_road.has_intersection_with(intersecting_road)
	#		if(len(intersects_at) == 0): continue
	#		if intersects_at[0].distance_squared_to(current_pos) < closest_intersection[0].distance_squared_to(current_pos):
	#			if(is_equal_approx(intersects_at[0].x, current_pos.x) and is_equal_approx(intersects_at[0].z, current_pos.z)): # trying to touch something its alr at, not for worrying b
	#				#push_error("It tried to intersect with itself?") # this error doesnt cause problems
	#				continue # In case idk its trying to intersect with where it is - this would be an error i think
	#			if is_equal_approx(intersects_at[0].x, new_road.get_end().x) and is_equal_approx(intersects_at[0].z, new_road.get_end().z): # if its a floating point error away
	#				closest_intersection = intersects_at;
	#				
	#				continue # if this happens its a success clause, it has hit the - update value without a new intersecting need, ready to return
	#				
	#			closest_intersection = intersects_at;
	#			road_to_intersect_next = intersecting_road
	#	
	#	if road_to_intersect_next == null:  # Run when a segment can be added that si not intersecting anything
	#		var final_road_segment:Road = Road.new(current_pos, closest_intersection[1], new_road.width_at(new_road.get_offset(current_pos, true)), new_road.width_at(1.0))
	#		out.append(_append_road(final_road_segment)) # this also ensures there are nodes for beginning and end.
	#		return out; # END CONDITION
	#	
	#	
	#	splice(get_road_index(road_to_intersect_next), closest_intersection[1])
	#	var road_segment:Road = Road.new(current_pos, closest_intersection[1], new_road.width_at(new_road.get_offset(current_pos, true)), new_road.width_at(new_road.get_offset(closest_intersection[0], true)))
	#	out.append(_append_road(road_segment))
	#	current_pos = closest_intersection[1]
	#	print_debug("current pos = ", current_pos, " goal pos = ", new_road.get_end())
	
	#return [] # Will never reach this

## Removes a road then cleans up any connections within the nodes that exist to said road
func remove_road(index:int) -> void:
	roads[index] = null;
	for node in nodes: # cleans up nodes connected to this road.
		var instance = node.connections.find(index)
		if instance != -1:
			node.connections.remove_at(instance);


##Adds node, or data to node. Non-resetting. Can use this to add connections to existing node. Returns index of node. 
func add_node(pos:Vector3, connections:Array[int] = []) -> int:
	var node_index:int = nodes_find(pos)
	if node_index == -1: # needs to add new node
		
		for i in range(0, len(nodes)): # attempt to place in a gap caused by node deletion. otherwise, simply append it.
			if nodes[i] == null:
				nodes[i] = RoadNode.new(pos, connections);
				return i
		nodes.append(RoadNode.new(pos, connections));
		return len(nodes) - 1
	
	else: # needs to edit node by adding new connections
		for new_connection in connections:
			if !nodes[node_index].connections.has(new_connection):
				nodes[node_index].connections.append(new_connection)
				
		return node_index
##Should only be called when a node is solitary; not linked to anything. Otherwise, throws error.
func remove_node(pos:Vector3) -> void:
	var index = nodes_find(pos)
	if(len(nodes[index].connections) != 0): push_error("Attempted to remove node which still had connections...")
	nodes[index] = null;

func move_node(id:int, new_pos:Vector3) -> void:
	nodes[id].pos = new_pos
	for road_id in nodes[id].connections:
		if(get_road_start_node(roads[road_id]) == id):
			roads[road_id]._set_start(new_pos)
		if(get_road_end_node(roads[road_id]) == id):
			roads[road_id]._set_end(new_pos)

##Separates a road at a given position. Returns the splice's position, As it cuts at the closest point to input pos. Force_pos decides whether it should only try to splice or if it should make an ew vertex at point.
func splice(road_index:int, pos:Vector3, force_pos:bool = true) -> int:
	#Check to see its not nonsensical
	if pos == roads[road_index].get_start() or pos == roads[road_index].get_end():
		return nodes_find(pos)
	
	
	if(force_pos):
		
		var old_road = roads[road_index]
		var new_road_1 := Road.new(old_road.get_start(), pos, old_road.width_at(0), old_road.width_at(old_road.get_offset(pos)))
		var new_road_2 := Road.new(old_road.get_end(), pos, old_road.width_at(1), old_road.width_at(old_road.get_offset(pos)))
		
		var new_node := add_node(pos)
		remove_road(road_index)
		_append_road(new_road_1)  # Might cause feedback loop
		_append_road(new_road_2)
		
		
		return new_node
		
	else:
		push_error("Attempted to splice at unforced pos, this not yet implemented")
		return -1
		#if(!road_index < len(roads)): push_error("Attempted to splice road at index too high, where no road exists"); return null
		#var to_splice: Road = roads.get(road_index)
		#if(to_splice == null): push_error("No Road at index ", road_index);
		#
		#var splice_offset:float = to_splice._curve.get_closest_offset(pos) # Check its not at either end
		#if(pos == to_splice.get_start()): return get_node_id_at(to_splice.get_start())
		#if(pos == to_splice.get_end()): return get_node_id_at(to_splice.get_end())
		#
		#remove_road(road_index);
		#var splice_pos:Vector3 = to_splice._curve.sample_baked(splice_offset); # samples curve as close to pos as possible.
		#
		#var road1 := Road.new(to_splice._curve.get_point_position(0), splice_pos, to_splice.start_width, to_splice.width_at(splice_offset))
		#var road2 := Road.new(splice_pos, to_splice._curve.get_point_position(1), to_splice.width_at(splice_offset),   to_splice.end_width)
		#add_road(road1)
		#add_road(road2)
		#
		##add_node(splice_pos, [len(roads)-1, len(roads)-2])
		#
		#return get_node_id_at(splice_pos)


##This forcibly appends it into the structure roads, only use if there won't be any possible intersections. Also updates nodes.
func _append_road(new_road:Road) -> int:
	var has_it:int = roads_find(new_road)
	if(has_it > -1): # check for dupes
		return has_it
	
	var insert_pos:int = -1; #    insert new road into first available space, otherwise append it.
	for i in range(0, len(roads)):
		if(roads[i] == null):
			roads[i] = new_road;
			insert_pos = i
			break
	if(insert_pos == -1): # if there wasnt room
		roads.append(new_road)
		insert_pos = len(roads)-1
	
	add_node(new_road.get_start(), [insert_pos])
	add_node(new_road.get_end(), [insert_pos])
	
	return insert_pos



#  ---  BLOCKS   ---

## Points *SHOULD* be clockwise
func add_block(from_nodes:Array[RoadNode]) -> int:
	var block := Block.new()
	for i in range(0, len(from_nodes)):
		var node_pos:Vector3 = from_nodes[i].get_pos()
		var next_node:RoadNode = from_nodes[posmod(i+1, len(from_nodes))] # positive modulos it back into the correct range 
		var prev_node:RoadNode = from_nodes[posmod(i-1, len(from_nodes))]
		
		# Moves the point inwards toi the crux
		var next_road_id:int = are_nodes_connected(from_nodes[i], next_node);
		if next_road_id == -1:
			push_error("Attempted to make a block in area not enclosed by roads")
			return -1
		var prev_road_id:int = are_nodes_connected(from_nodes[i], prev_node);
		if prev_road_id == -1:
			push_error("Attempted to make a block in area not enclosed by roads")
			return -1
		
		var next_road := roads[next_road_id]
		var prev_road := roads[prev_road_id]
		var next_road_dir:Vector3 = next_road.get_dir_from(node_pos, true)
		var prev_road_dir:Vector3 = prev_road.get_dir_from(node_pos, true)
		var angle_between_roads = next_road_dir.angle_to(prev_road_dir)
		if(fmod(angle_between_roads+0.0001, PI) < 0.0001 and next_road.get_width_by(node_pos) != prev_road.get_width_by(node_pos)):
			push_error("tried to build a block around a node where its two relevant roads encapsulating the block are parallel, yet have incongruent widths")
			return -1
		var offset_1:Vector3 = prev_road.get_width_by(node_pos)/2 * sin(angle_between_roads) * next_road_dir
		var offset_2:Vector3 = next_road.get_width_by(node_pos)/2 * sin(angle_between_roads) * prev_road_dir
		
		
		block.add_point(node_pos + offset_1 + offset_2)
		block.add_edge_roadnode(nodes.find(from_nodes[i]))
	
	_append_block(block)
	
	return -1

func _append_block(new_block:Block) -> int:
	var has_it:int = blocks_find(new_block)
	if(has_it > 1):
		return has_it
	
	var insert_pos:int = -1;
	for i in range(0,len(blocks)):
		if blocks[i] == null:
			blocks[i] = new_block
			return i
	
	# If no room in the inn
	blocks.append(new_block)
	return len(blocks) - 1

## Returns its index, returns -1 if it is not in `blocks` yet
func blocks_find(block:Block) -> int:
	for i in range(0, len(blocks)):
		if blocks[i] == null: continue
		if blocks[i] == block:
			return i
	return -1

#  ---  GETTERS  ---  

## Checks what roads may intersect with a particular road.
func check_intersections(road:Road) -> Array[Road]:
	var intersecting_roads:Array[Road] = []
	for other_road in roads:
		if other_road == null: continue
		if road.has_intersection_with(other_road):
			if(road == other_road): continue # just in case it counts the same road as intersecting with itself
			intersecting_roads.append(other_road)
	
	return intersecting_roads

func nodes_has(pos:Vector3) -> bool:
	for node in nodes:
		if node.pos == pos:
			return true
	return false

## Returns -1 if not found
func nodes_find(pos:Vector3) -> int:
	for i in range(0, len(nodes)):
		if nodes[i].pos == pos:
			return i
	return -1

## returns index of road that connects the two nodes
func are_nodes_connected(a:RoadNode, b:RoadNode) -> int:
	for con in a.connections:
		for conb in b.connections:
			if con == conb:
				return con
	
	return -1

func roads_has(road_a:Road) -> bool:
	for road_b in roads:
		if road_b == null: continue
		if (road_a.get_start() == road_b.get_start() and road_a.get_end() == road_b.get_end()) or (road_a.get_start() == road_b.get_end() and road_a.get_end() == road_b.get_start()):
			return true
	return false

func roads_find(road_a:Road) -> int:
	for i in range(0, len(roads)):
		if(roads[i] == null): continue
		if(road_a.get_start() == roads[i].get_start() and road_a.get_end() == roads[i].get_end()) or (road_a.get_start() == roads[i].get_end() and road_a.get_end() == roads[i].get_start()):
			return i
	return -1

##gets the index in the road array ofa  set road element.
func get_road_index(road:Road) -> int:
	for i in range(0, len(roads)):
		if roads[i] == road:
			return i
	return -1

func get_road_start_node(road:Road) -> int:
	return nodes_find(road.get_start())

func get_road_end_node(road:Road) -> int:
	return nodes_find(road.get_end())

##Returns its index. Finds the road segment in common between 2 nodes. Will only return the first it finds.
func get_road_connecting(node_1:RoadNode, node_2:RoadNode) -> int:
	for connection in node_1.connections:
		if(node_2.connections.has(connection)):
			return connection
	return -1

func get_node_at(pos:Vector3) -> RoadNode:
	for node in nodes:
		if node.pos == pos:
			return node;
	push_error("Could not find road node at position ", pos)
	
	return null

func get_node_id_at(pos:Vector3) -> int:
	var i = 0
	while i < len(nodes):
		if nodes[i].pos == pos:
			return i
	push_error("Could not find road node at position ", pos)
	return -1


func get_closest_node_to(pos:Vector3):
	if(len(nodes) == 0): push_error("Attempted to find closest point when there are no initialised points."); return
	#var closest_point:Vector3;
	var closest_node:RoadNode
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

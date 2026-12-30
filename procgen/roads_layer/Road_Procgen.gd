class_name Road_Procgen extends Procgen

var network:Road_Network:
	set(v):
		network = v
	get():
		if(network == null):
			push_warning("Attempted to get road_network before it was initialised.")
			network = Road_Network.new()
		return network

func _init(set_seed:int) -> void:
	super(set_seed)
	network = Road_Network.new()

func _ready() -> void:
	pass

#
#func origin_roads_river_tangent(terrain:Terrain):
#	var river_start:Vector3 = terrain.river.sample(0, 0); # will cause problems when rive rgeneration extended
#	var river_end:Vector3 = terrain.river.sample(terrain.river.point_count, 0)
#	var river_perpendicular:Vector3 = ((river_end - river_start) * Vector3(1,0,1)).rotated(Vector3.UP, -PI/2 if rng.randf() > 0.5 else PI/2).normalized()
#	var tangent_offset := terrain.river.get_closest_offset(river_perpendicular * 300); # get closest point tengentially.
#	#River originates at Zero
#	var tangent_origin := Vector3.ZERO + river_perpendicular * rng.randfn(15, 3)
#	var tangent : Vector3 = river_perpendicular.rotated(Vector3.UP, PI/2);
#	
#	
#	var tangent_road :Road = Road.new(tangent_origin - tangent * 10, tangent_origin + tangent * 10)
#	network.add_road(tangent_road);
#	var splice_pos:Vector3 = network.splice(0, Vector3.ZERO).pos # splice this tangent road by half.
#	
#	var perpendicular_road:Road = Road.new(splice_pos, splice_pos + river_perpendicular.normalized() * 10)
#	network.add_road(perpendicular_road)



func new_gridiron(origin:Vector3, city:City):
	var size_x:int = 8; # in Vertices
	var size_y:int = 5
	
	
	var points:Array[Array]
	var point_sizes:Array[Array]
	for i in range(0, size_x):
		points.append([])
		point_sizes.append([])
		for ii in range(0, size_y):
			var x :float = 0.5 - size_x/2.0 + i
			var z :float = 0.5 - size_y/2.0 + ii
			
			var pos:Vector3 = Vector3(origin.x + x*city.global.get_grid_size() + rng.randf_range(-10, 10),
				0,
				origin.z + z*city.global.get_grid_size() + rng.randf_range(-10, 10)
				);
			pos.y = 10.0 + city.terrain.get_elev_at(Vector2(pos.x, pos.z)) + randf_range(0.0, 20.0)
			
			points[i].append(pos);
			point_sizes[i].append(rng.randf_range(4.0, 16.0) + rng.randf_range(0.0, 8.0))
	
	for x in range(0, size_x): # add points
		for y in range(0, size_y):
			if x < size_x-1:
				var new_road:Road = Road.new(points[x][y], points[x+1][y], point_sizes[x][y], point_sizes[x+1][y])
				network.add_road(new_road)
			if y < size_y-1:
				var new_road:Road = Road.new(points[x][y], points[x][y+1], point_sizes[x][y], point_sizes[x][y+1])
				network.add_road(new_road)
	
	
	for x in range(0, size_x-1): # Add Blocks
		for y in range(0, size_y-1):
			network.add_block([network.get_node_at(points[x][y]),
				network.get_node_at(points[x+1][y]),
				network.get_node_at(points[x+1][y+1]),
				network.get_node_at(points[x][y+1])
			]);




# June 26 work, not used any more from below
##Attempts to add a new block originating from a node, using random spinning off autogeneration
#func add_block(node:RoadNode):
#	if len(node.connections) < 3: return false; # failed, not enough connections. to have interior angles
#	
#	var suitable_intersections:Array[Road]
#	
#	#TODO: Randomsie the order of these so its not always up, beacsue this can lead to patterns?
#	for i in range(0, len(node.connections) - 1): # find suitable intersections: Acute angles less than 120 odd degrees to pick random oens to try put a block there.
#		var road_1:Road = network.roads[node.connections[ i ]];
#		for ii in range(i, len(node.connections)):
#			if i != ii: # if theyre the same, useless, comparing the same road to itself
#				var road_2:Road = network.roads[node.connections[ ii ]];
#				var road_1_direction:Vector3 = road_1.direction_from(node.pos)
#				var road_2_direction:Vector3 = road_2.direction_from(node.pos)
#				
#				var angle_between:float = road_1_direction.angle_to(road_2_direction);
#				
#				
#				
#				if angle_between < 2.094: # is less than 120deg, add it to suitable pairs.
#					suitable_intersections.append(road_1)
#					suitable_intersections.append(road_2)
#	
#	
#	while len(suitable_intersections) > 0: # operate on each element in a random order
#		var suitable_intersection_index:int = randi_range(0, (len(suitable_intersections)/2)-1) * 2 # get index from which i and i+1 are roads 1 and 2
#		
#		var road_1:Road = suitable_intersections.get(suitable_intersection_index);
#		var road_2:Road = suitable_intersections.get(suitable_intersection_index+1);
#		suitable_intersections.remove_at(suitable_intersection_index+1)
#		suitable_intersections.remove_at(suitable_intersection_index)
#		
#		var block_size_1:float = rng.randf_range(60,180)
#		var block_size_2:float = rng.randf_range(60,180)
#		var block:Block = Block.new();
#		block.add_point(node.pos)
#		
#		if abs(block_size_1 - road_1.length()) < 10.0: # if its close, fix to be exact. TODO: make it depend on prevalence of the intersection.
#			if rng.randf() < 0.7:
#				block_size_1 = road_1.length()
#		
#		var block_corner:RoadNode = make_road(node, road_1.direction_from(node.pos), block_size_1) # Builds new road
#		var block_corner_3:RoadNode = make_road(node, road_2.direction_from(node.pos), block_size_2)
#		var block_corner_2:RoadNode = make_road(block_corner, road_2.direction_from(node.pos), block_size_2)
#		
#		var final_road:Road = Road.new(block_corner_2.pos, block_corner_3.pos)
#		network.add_road(final_road)
#		
#		#block.add_point(block_corner.pos)
#		#TIme to go along block side 2's vector.
#		
#		#Do not return if failed to make a block, otherwise continue within loop.
#		return

# OLD FNS that odo too much, work allotted to Road Network
#TODO: Function that Makes road that is parrallel ish to another road
#TODO: Way to pass a road_path like for pathfinding, or passing a path into a thing like a block idk bruh

#func add_road(start:Vector3, end:Vector3) -> Road:
#	pass
#
###Makes a road in the direction from the base node; and then returns the RoadNode at which it ended at - either on an existing road, spliced, or on a new extension.
#func make_road(start:RoadNode, direction:Vector3, distance:float) -> RoadNode:
#	direction = direction.normalized()
#	
#	var old_direction:Vector3 = direction
#	var current_node:RoadNode = start;
#	var remaining_distance:float = distance
#	
#	while true: #Until loop; condition is at the end.
#		
#		
#		var road_direction:Vector3 = old_direction # Play with direction to get wavy path.
#		if rng.randf() < 0.33: # 0.33 chance to continue old road direction, 0.33 to rotate randomly, 0.33 to point mroe towards direction of travel.
#			road_direction = old_direction
#		elif(rng.randf() < 0.5):
#			road_direction = old_direction.rotated(Vector3.UP, rng.randfn(0, 0.25)) # this could get out of hand for larger blocks - might need comparison to original direction
#		else:
#			road_direction = road_direction.lerp(direction, rng.randf_range(0.1, 0.5)) # brings back towards goal direction
#		
#		var next_node:RoadNode = make_road_segment(current_node, road_direction, rng.randf_range(10, 70))
#		var next_road_index:int = network.get_road_connecting(current_node, next_node)
#		var next_road:Road = network.roads[next_road_index];
#		
#		var distance_travelled:float = next_node.pos.distance_to(current_node.pos)
#		remaining_distance -= distance_travelled
#		
#		if(remaining_distance <= 0): # check done condition
#			var final_node:RoadNode = network.splice(next_road_index, current_node.pos + next_road.direction_from(current_node.pos) * distance_travelled);
#			return final_node
#		
#		#Update to next node, at the end of next_road.
#		old_direction = next_road.direction_from(current_node.pos);
#		current_node = next_node
#		
#	
#	#Should not escape loop without returning a value. This return statement satisfies ther parser.
#	push_error("HUH")
#	return null
#
###The distance this takes is only used if there is no appropriate road segement to continue along.
#func make_road_segment(start:RoadNode, direction:Vector3, distance:float) -> RoadNode:
#	var next_road:Road;
#	var next_road_index:int;
#	
#	# Picks the road to use next by setting next_road. May or may not set next_road, depending on how good the options may be.
#	for prospective_road_index in start.get_connections_unordered(rng):
#		var prospective_road:Road = network.roads[prospective_road_index]
#		var new_direction:Vector3 = prospective_road.direction_from(start.pos);
#		var angle:float = direction.angle_to(new_direction)
#		angle = clampf(angle, PI*0.167, PI*0.3);
#		
#		var use_road:bool = rng.randf() < remap(angle, PI*0.3, PI*0.167, 0, 1); # get chance itll use the road, 0% at 0.3pi, 100% at 0.167pi or less.
#		if(use_road):
#			next_road = prospective_road
#			next_road_index = network.get_road_index(next_road)
#			break
#		
#	
#	if(next_road) == null: #If it has to make the new road, does so here:
#		var road_direction:Vector3 = direction
#		
#		next_road = Road.new(start.pos, start.pos + road_direction * distance) # road lengths, configure TODO later
#		next_road_index = network.add_road(next_road)
#	
#	return network.get_node_at(next_road.get_other_end(start.pos)); # gets next position node

#func make_road_destination(start:RoadNode, end:RoadNode):
#	pass

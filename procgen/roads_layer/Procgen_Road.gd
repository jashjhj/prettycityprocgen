class_name Procgen_Road extends Procgen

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

func _ready() -> void:
	pass


func origin_roads_river_tangent(terrain:Terrain):
	var river_start:Vector3 = terrain.river.sample(0, 0); # will cause problems when rive rgeneration extended
	var river_end:Vector3 = terrain.river.sample(terrain.river.point_count, 0)
	var river_perpendicular:Vector3 = ((river_end - river_start) * Vector3(1,0,1)).rotated(Vector3.UP, -PI/2 if rng.randf() > 0.5 else PI/2).normalized()
	var tangent_offset := terrain.river.get_closest_offset(river_perpendicular * 300); # get closest point tengentially.
	#River originates at Zero
	var tangent_origin := Vector3.ZERO + river_perpendicular * rng.randfn(15, 3)
	var tangent : Vector3 = river_perpendicular.rotated(Vector3.UP, PI/2);
	network = Road_Network.new()
	
	var tangent_road :Road = Road.new(tangent_origin - tangent * 100, tangent_origin + tangent * 100)
	network.add_road(tangent_road);
	
	var perpendicular_road:Road = Road.new(network.splice(0, Vector3.ZERO), river_perpendicular.normalized() * 100)
	network.add_road(perpendicular_road)


##Attempts toa dd a new block originating from a node.
func add_block(node:Road_Node):
	
	if len(node.connections) < 3: return false; # failed, not enough connections. to have interior angles
	
	
	for i in range(0, len(node.connections) - 1):
		var road1:Road = network.roads[node.connections[ i ]];
		for ii in range(i, len(node.connections)):
			if i != ii: # if theyre the same, useless, comparing the same road to itself
				var road2:Road = network.roads[node.connections[ ii ]];
				var road1_direction:Vector3 = road1.direction_from(node.pos)
				var road2_direction:Vector3 = road2.direction_from(node.pos)
				
				var angle_between:float = road1_direction.angle_to(road2_direction);
				

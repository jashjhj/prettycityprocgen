class_name Procgen_Road extends Procgen

var road_network:Road_Network:
	set(v):
		road_network = v
	get():
		if(road_network == null):
			push_warning("Attempted to get road_network before it was initialised.")
			road_network = Road_Network.new()
		return road_network

func _init(set_seed:int) -> void:
	super(set_seed)

func _ready() -> void:
	pass

#func unconstrained(start:Vector3, direction:Vector3, length:float, eccentricity:float) -> Curve3D:
	#var curve := Curve3D.new()
	#direction = direction.normalized();
	#
	#var current_pos:Vector3 = start;
	#
	#for i in range(0, floor(length) + 1):
		#var new_direction = direction.rotated(Vector3.UP, (rng.randf() -0.5) * eccentricity * 0.1);
		#curve.add_point(current_pos, direction/2, new_direction/2);
		#current_pos += new_direction;
		#direction = new_direction;
	#
	#return curve;

func origin_roads_river_tangent(terrain:Terrain):
	var river_start:Vector3 = terrain.river.sample(0, 0); # will cause problems when rive rgeneration extended
	var river_end:Vector3 = terrain.river.sample(terrain.river.point_count, 0)
	var river_perpendicular:Vector3 = ((river_end - river_start) * Vector3(1,0,1)).rotated(Vector3.UP, -PI/2 if rng.randf() > 0.5 else PI/2).normalized()
	var tangent_offset := terrain.river.get_closest_offset(river_perpendicular * 300); # get closest point tengentially.
	#River originates at Zero
	var tangent_origin := Vector3.ZERO + river_perpendicular * rng.randfn(15, 3)
	var tangent : Vector3 = river_perpendicular.rotated(Vector3.UP, PI/2);
	road_network = Road_Network.new()
	road_network.add_road(tangent_origin - tangent * 100, tangent_origin + tangent * 100);
	road_network.add_road(road_network.splice(0, Vector3.ZERO), river_perpendicular.normalized() * 100)
	

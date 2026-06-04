class_name City_Generator extends Node3D

var city:City;
var rng_seed:int;

func _ready() -> void:
	rng_seed = randi();
	
	var terrain_manager = Terrain_Manager.new(rng_seed)
	add_child(terrain_manager)
	terrain_manager.initialise_basic()
	
	city = City.new()
	city.terrain = terrain_manager.terrain;
	
	var road_generator := Procgen_Road.new(rng_seed)
	road_generator.origin_roads_river_tangent(terrain_manager.terrain)
	#road_generator.road_network.add_road(Vector3(10, 10, 10), Vector3(-10, 10, -10))
	
	var block_build_nodes := road_generator.network.nodes.duplicate()
	for node in block_build_nodes:
		road_generator.add_block(node)
	
	
	
	city.road_network = road_generator.network;
	var road_renderer:= Road3D_Renderer.new();
	add_child(road_renderer)
	road_renderer.run(city.road_network)
	

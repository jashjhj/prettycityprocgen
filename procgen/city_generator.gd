class_name City_Generator extends Node3D

var city:City;
var rng_seed:int;

func _ready() -> void:
	rng_seed = randi();
	
	var terrain_procgen = Terrain_Procgen.new(rng_seed)
	add_child(terrain_procgen) # thi is because texture came first and it has in-built rendering. NOT GREAT!
	terrain_procgen.initialise_basic()
	
	var city_globals_procgen = City_Globals_Procgen.new(rng_seed)
	
	city = City.new()
	city.terrain = terrain_procgen.terrain;
	city.global = city_globals_procgen.city_globals
	
	var road_generator := Road_Procgen.new(rng_seed)
	road_generator.new_gridiron(Vector3.ONE, city)
	#road_generator.road_network.add_road(Vector3(10, 10, 10), Vector3(-10, 10, -10))
	
	#var block_build_nodes := road_generator.network.nodes.duplicate()
	#for node in block_build_nodes:
	#	road_generator.add_block(node)
	
	
	#here on in this function is simply the rendering. things have already6 been calculated.
	
	city.road_network = road_generator.network;
	
	var road_renderer:= Road3D_Renderer.new();
	add_child(road_renderer)
	road_renderer.run(city.road_network)
	
	var road_node_renderer := RoadNode3D_Renderer.new()
	add_child(road_node_renderer)
	road_node_renderer.run(city.road_network)
	
	var block_renderer := Block3D_Renderer.new()
	add_child(block_renderer)
	block_renderer.run(city.road_network)

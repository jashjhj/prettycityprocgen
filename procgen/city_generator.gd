class_name City_Generator extends Node3D

var terrain_manager:Terrain_Manager;
var rng_seed:int;

func _ready() -> void:
	rng_seed = randi();
	
	terrain_manager = Terrain_Manager.new(rng_seed)
	add_child(terrain_manager)
	
	generate()

func generate():
	terrain_manager.initialise_basic()
	generate_city()



func generate_city():
	var road_generator := Procgen_Road.new(rng_seed)
	
	var road := road_generator.unconstrained(Vector3.ZERO, Vector3.FORWARD, 200, 1.0);
	for i in road.point_count:
		var node:Node3D = preload("res://procgen/debug_nodes/path_node.tscn").instantiate()
		add_child(node)
		node.global_position = road.get_point_position(i)
		node.look_at(node.global_position + road.get_point_out(i), Vector3.UP);

class_name City_Generator extends Node3D


func _ready() -> void:
	generate(randi())

func generate(seed:int):
	generate_terrain(seed)
	generate_city(seed)


func generate_terrain(seed:int):
	var terrain_generator := Procgen_Terrain.new(seed);
	await get_tree().create_timer(1.0).timeout
	add_child(await terrain_generator.valley_around_river(terrain_generator.origin_river()))


func generate_city(seed:int):
	var road_generator := Procgen_Road.new(seed)
	
	var road := road_generator.unconstrained(Vector3.ZERO, Vector3.FORWARD, 200, 1.0);
	for i in road.point_count:
		var node:Node3D = preload("res://procgen/debug_nodes/path_node.tscn").instantiate()
		add_child(node)
		node.global_position = road.get_point_position(i)
		node.look_at(node.global_position + road.get_point_out(i), Vector3.UP);

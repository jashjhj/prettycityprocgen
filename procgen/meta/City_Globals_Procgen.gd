class_name City_Globals_Procgen extends Procgen

var city_globals:City_Globals

func _init(set_seed:int) -> void:
	super(set_seed)
	city_globals = City_Globals.new();
	city_globals.grid_size = rng.randf_range(70, 140)

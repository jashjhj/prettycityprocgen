class_name Terrain_Procgen extends Procgen

var cells:Array[Procgen_Terrain_Cell]
var terrain:Terrain;

func initialise_basic():
	terrain = Terrain.new()
	terrain.river = origin_river();
	
	for x in range(-2, 3):
		for y in range(-2, 3):
			var new_cell = Procgen_Terrain_Cell.new(starting_seed)
			add_child(new_cell)
			new_cell.global_position = Vector3(200*x, 0, 200*y)
			cells.append(new_cell)
	
	for cell in cells:
		await cell.generate(terrain.river)



func origin_river() -> Curve3D:
	var river := Curve3D.new();
	impregnate_rng(0)
	var river_origin:Vector3 =  (Vector3.FORWARD * 400).rotated(Vector3.UP, 2*PI*rng.randf()) # river passes through the origin.
	var river_width:float = randfn(10, 2)
	var river_direction = (-river_origin).normalized()
	river.add_point(river_origin, Vector3.ZERO, river_direction);
	river.add_point(river_origin + river_direction * 800, river_direction, Vector3.ZERO)
	return river

class_name Terrain extends Resource

var river:Curve3D;

func get_elev_at(pos:Vector2) -> float:
	var terrain_height:float = (Vector3(pos.x, 0, pos.y)).distance_squared_to(river.get_closest_point(Vector3(pos.x, 0, pos.y))) * 0.0002
	
	return terrain_height

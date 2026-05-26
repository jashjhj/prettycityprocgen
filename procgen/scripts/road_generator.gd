class_name Procgen_Road extends Procgen

func _ready() -> void:
	pass

func unconstrained(start:Vector3, direction:Vector3, length:float, eccentricity:float) -> Curve3D:
	var curve := Curve3D.new()
	direction = direction.normalized();
	
	var current_pos:Vector3 = start;
	
	for i in range(0, floor(length) + 1):
		var new_direction = direction.rotated(Vector3.UP, (rng.randf() -0.5) * eccentricity * 0.1);
		curve.add_point(current_pos, direction/2, new_direction/2);
		current_pos += new_direction;
		direction = new_direction;
	
	return curve;

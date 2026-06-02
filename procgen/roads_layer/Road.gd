class_name Road extends Resource;

var curve:Curve3D;
var start_width:float;
var end_width:float;


func _init() -> void:
	curve = Curve3D.new();

func width_at(offset:float):
	return lerpf(start_width,end_width,offset)

class_name Road_Node extends Resource

var pos:Vector3;
var connections:Array[int]

func _init(position:Vector3, links:Array[int] = []) -> void:
	pos = position;
	connections = links

func add_connection(index:int) -> void:
	connections.append(index)
	

class_name RoadNode extends Resource

var pos:Vector3;
var connections:Array[int]

func _init(position:Vector3, links:Array[int] = []) -> void:
	pos = position;
	connections = links

func add_connection(index:int) -> void:
	connections.append(index)



##Returns conenctions in a random order using a process's RNG to preent favouring.
func get_connections_unordered(rng:RandomNumberGenerator) -> Array[int]:
	var out:Array[int] = []
	var uncopied:Array[int] = connections.duplicate() # duplicate it lest it edit real list.
	for i in range(0, len(uncopied)):
		out.append(uncopied.pop_at(rng.randi_range(0, len(uncopied)-1)))
	
	return out


# --- GETTERS --- #
func get_pos() -> Vector3:
	return pos

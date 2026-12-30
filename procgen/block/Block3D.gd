class_name Block3D extends Node3D

var data:Block
var mesh:MeshInstance3D;


func _init(block:Block) -> void:
	data = block

func _ready() -> void:
	var array_mesh = create_mesh();
	mesh = MeshInstance3D.new()
	mesh.mesh = array_mesh
	mesh.set_surface_override_material(0, load("res://procgen/block/BlockDebugMaterial.tres"))
	add_child(mesh)

##Quality is maximum length of mesh segment
func create_mesh() -> ArrayMesh:
	
	
	#Surface mesh generation
	var vertices = PackedVector3Array();
	var uvs = PackedVector2Array();
	var normals = PackedVector3Array();
	var index = PackedInt32Array();
	
	for i in range(0, len(data._outer_bounds)+1): # +1 for end point
		var point_pos:Vector2 = data._outer_bounds[posmod(i, len(data._outer_bounds))]
		var centre_point:Vector3 = Vector3(point_pos.x, 0, point_pos.y)
		
		vertices.append(centre_point + Vector3.UP * 100);
		vertices.append(centre_point);
		uvs.append(Vector2(0, 0))
		uvs.append(Vector2(1, 1))
		normals.append(Vector3.UP)
		normals.append(Vector3.UP)
	
	for i in range(0, len(data._outer_bounds)): # indexes for traingle shapes
		index.append(2*i+1)
		index.append(2*i+2)
		index.append(2*i+0)
		
		index.append(2*i+2)
		index.append(2*i+1)
		index.append(2*i+3)
	
	var array_mesh:ArrayMesh = ArrayMesh.new();
	var mesh_array = [];
	mesh_array.resize(Mesh.ARRAY_MAX)
	mesh_array[Mesh.ARRAY_VERTEX] = vertices;
	mesh_array[Mesh.ARRAY_TEX_UV] = uvs;
	mesh_array[Mesh.ARRAY_NORMAL] = normals;
	mesh_array[Mesh.ARRAY_INDEX] = index;
	
	array_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, mesh_array);
	
	
	
	return array_mesh

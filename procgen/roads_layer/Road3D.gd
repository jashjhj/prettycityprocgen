class_name Road3D extends Node3D

var data:Road;
var mesh:MeshInstance3D;

func _init(road:Road) -> void:
	data = road

func _ready() -> void:
	var array_mesh = create_mesh(0.5);
	mesh = MeshInstance3D.new()
	mesh.mesh = array_mesh
	add_child(mesh)

##Quality is maximum length of mesh segment
func create_mesh(quality:float) -> ArrayMesh:
	
	var road_length:float = data._curve.get_baked_length()
	var points_along_edge:int = ceilf(road_length/quality) # upper barrier, lampposts not gaps.
	var points_interval:float = road_length / points_along_edge
	
	
	#Surface mesh generation
	var vertices = PackedVector3Array();
	var uvs = PackedVector2Array();
	var normals = PackedVector3Array();
	var index = PackedInt32Array();
	
	for i in range(0, points_along_edge+1): # +1 for end point
		var centre_point:Vector3 = data._curve.sample_baked(i*points_interval);
		var point_right:Vector3 = data._curve.sample_baked_with_rotation(i*points_interval).basis.x;
		
		vertices.append(centre_point + point_right * data.width_at(i*points_interval)/2 + Vector3.UP * 10 * float(data.name));
		vertices.append(centre_point - point_right * data.width_at(i*points_interval)/2 + Vector3.UP * 10);
		uvs.append(Vector2(0, i / float(points_along_edge)))
		uvs.append(Vector2(1, i / float(points_along_edge)))
		normals.append(Vector3.UP)
		normals.append(Vector3.UP)
	
	for i in range(0, points_along_edge): # indexes for traingle shapes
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

class_name Procgen_Terrain_Cell extends Procgen


func generate(river:Curve3D):
	add_child(await valley_around_river(river));

func valley_around_river(river:Curve3D) -> MeshInstance3D:
	#impregnate_rng(global_position)
	var terrain_size_x:float = 200
	var terrain_size_y:float = 200;
	var terrain_density:float = 8;
	
	var size_points_x:int = floor(terrain_size_x/terrain_density)
	var size_points_y:int = floor(terrain_size_y/terrain_density)
	
	var noise_texture:= NoiseTexture2D.new(); # calculate floor randomness
	noise_texture.width = size_points_x+1
	noise_texture.height = size_points_y+1
	noise_texture.noise = FastNoiseLite.new();
	noise_texture.noise.offset = Vector3(global_position.x, global_position.z, 0) / terrain_density
	noise_texture.noise.seed = starting_seed
	noise_texture.noise.frequency = 0.005
	noise_texture.normalize = false
	await noise_texture.changed # wait for it to initialise
	var noise_image := noise_texture.get_image()
	
	var noise_normals_texture := NoiseTexture2D.new(); # calculate normal map
	noise_normals_texture.width = size_points_x+2
	noise_normals_texture.height = size_points_y+2
	noise_normals_texture.noise = FastNoiseLite.new();
	noise_normals_texture.noise.offset = Vector3(global_position.x, global_position.z, 0) / terrain_density
	noise_normals_texture.noise.seed = starting_seed
	noise_normals_texture.noise.frequency = 0.005
	noise_normals_texture.as_normal_map = true
	noise_normals_texture.normalize = false
	await noise_normals_texture.changed # wait for it to initialise
	var noise_normals_image := noise_normals_texture.get_image()
	
	#Surface mesh generation
	var vertices = PackedVector3Array();
	var uvs = PackedVector2Array();
	var normals = PackedVector3Array();
	var index = PackedInt32Array();
	
	for x in range(0, size_points_x + 1): # generate terrain
		for y in range(0, size_points_y + 1):
			var current_position:Vector3 = Vector3(-terrain_size_x/2 + x*terrain_density, 0, -terrain_size_y/2 + y*terrain_density)
			var terrain_height:float = (global_position+current_position).distance_squared_to(river.get_closest_point(global_position+current_position)) * 0.0002
			if (global_position+current_position).distance_squared_to(river.get_closest_point(global_position+current_position)) < 10:
				terrain_height = -4.5
			
			terrain_height += (noise_image.get_pixel(x, y).get_luminance() - 0.5) * 10;
			
			vertices.append(current_position + Vector3.UP * terrain_height - Vector3.UP * 10)
			var point_normal:Color = noise_normals_image.get_pixel(x, y)
			normals.append(Vector3(point_normal.r, point_normal.g, point_normal.b));
			uvs.append(Vector2(float(x) / float(size_points_x), float(y) / float(size_points_y)))
	
	for x in range(0, size_points_x): # add triangle coding
		for y in range(0, (size_points_y)):
			index.append((x+1) + (y+1)*(size_points_x+1))
			index.append((x+1) + y    *(size_points_x+1))
			index.append(x     + y    *(size_points_x+1))
			
			
			index.append(x     + (y+1)*(size_points_x+1))
			index.append((x+1) + (y+1)*(size_points_x+1))
			index.append(x     + y    *(size_points_x+1))
	
	
	
	var mesh_array = []
	mesh_array.resize(Mesh.ARRAY_MAX);
	mesh_array[Mesh.ARRAY_VERTEX] = vertices;
	mesh_array[Mesh.ARRAY_TEX_UV] = uvs;
	mesh_array[Mesh.ARRAY_NORMAL] = normals;
	mesh_array[Mesh.ARRAY_INDEX] = index;
	var terrain_mesh:ArrayMesh = ArrayMesh.new()
	terrain_mesh.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, mesh_array)
	terrain_mesh.surface_set_material(0, load("res://procgen/terrain/terrain_material.tres"))
	
	var mesh := MeshInstance3D.new()
	mesh.mesh = terrain_mesh
	return mesh

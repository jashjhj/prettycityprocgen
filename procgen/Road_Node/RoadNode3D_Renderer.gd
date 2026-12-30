class_name RoadNode3D_Renderer extends Node3D

func run(network:Road_Network):
	
	for node in network.nodes:
		if node == null: continue
		
		var node3d = RoadNode3D.new(node)
		add_child(node3d);

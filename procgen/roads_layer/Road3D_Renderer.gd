class_name Road3D_Renderer extends Node3D

func run(network:Road_Network):
	
	for road in network.roads:
		if road == null: continue
		
		var road3d = Road3D.new(road)
		add_child(road3d);

class_name Block3D_Renderer extends Node3D

func run(network:Road_Network):
	
	for block in network.blocks:
		if block == null: continue
		
		var block3d = Block3D.new(block)
		add_child(block3d);

class_name RoadNode3D extends Node3D

var data:RoadNode

func _init(node:RoadNode) -> void:
	data = node

func _ready() -> void:
	var model:Node3D = load("res://procgen/Road_Node/Debug_Model.tscn").instantiate()
	global_position = data.pos
	add_child(model)

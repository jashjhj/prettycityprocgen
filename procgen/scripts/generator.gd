class_name Procgen extends Node

@export var seed:int = 0

var rng:RandomNumberGenerator;

func _init(set_seed:int) -> void:
	seed = set_seed;
	rng = RandomNumberGenerator.new()
	rng.seed = seed;

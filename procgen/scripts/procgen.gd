class_name Procgen extends Node3D
## Contains the functionality required for rng

var starting_seed:int = 0;

var rng:RandomNumberGenerator;

func _init(set_seed:int) -> void:
	starting_seed = set_seed;
	rng = RandomNumberGenerator.new()
	rng.seed = starting_seed;

##Impregnates the seed with usually the current location, or any discerning factor.
func impregnate_rng(value:Variant) -> void:
	rng.seed = starting_seed + (hash(value) << 32)

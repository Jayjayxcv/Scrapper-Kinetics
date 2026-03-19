extends Node3D
class_name MapGeneratorManager

@export var map_generator: MapGenerator

func generate_map(seed: int) -> void:
	map_generator.spawn_rooms(seed)

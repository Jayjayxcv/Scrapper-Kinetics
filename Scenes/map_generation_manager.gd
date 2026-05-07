extends Node3D
class_name MapGeneratorManager

@export var map_generator: MapGenerator

#signal generated

func generate_map(seed: int) -> void:
	map_generator.spawn_rooms(seed)
	#generated.emit()

func regenerate_map(seed: int) -> void:
	map_generator.reset_and_respawn(seed)

extends Node3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var mapgen_base: MapGeneratorManager = $MapGenerationScene
	mapgen_base.generate_map(0)

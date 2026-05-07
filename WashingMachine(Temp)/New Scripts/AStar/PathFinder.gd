class_name PathFinder extends Node

@export var pathManager: AStarManager

@export var SearchStart: int
@export var SearchEnd: int

@export var line: LineRender

func _ready() -> void:
	#var base_scene: MapGeneratorManager = $"../MapGenerationScene"
	#pathManager = base_scene.map_generator.pathManager
	pass

#func _process(_delta: float) -> void:
#	if Input.is_action_just_pressed("secondary_interact"):
#		print("show line")
#		var max: int = pathManager.AStar.get_point_count()
#		var rand1: int = randi_range(1, max)
#		var rand2: int = randi_range(1, max)

		
#		findPath(rand1, rand2)

func findPath(id1: int, id2: int) -> void:
	var first: bool = true
	var path: PackedVector3Array = AStarManager.AStar.get_point_path(id1, id2)
	var lastV: Vector3
	for v in path:
		if !first:
#			line.line(lastV,v)
			pass
		else:
			first = false
		lastV = v

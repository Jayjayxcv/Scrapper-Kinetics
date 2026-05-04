class_name EnemySpawner extends Node

# Spawns

@export var StandardEnemies : Array[PackedScene]

@export var RoomEnemies: Dictionary[String,PackedScene]

@export var StandardEnemyCount : int = 2

@export var PathManager: AStarManager

@onready var AStar: AStar3D = AStarManager.AStar

var instance : Node3D

func spawn() -> void:
	while StandardEnemyCount > 0:
		var nextEnemy: int = randi_range(0, StandardEnemies.size() - 1)
		var nextSpawnID: int = randi_range(0, AStar.get_point_count() - 1)
		var p : PackedScene = StandardEnemies[nextEnemy]
		instance = p.instantiate() as Node3D
		add_child(instance)
		instance.scale = Vector3(0.5, 0.5, 0.5)
		instance.global_position = AStar.get_point_position(nextSpawnID)
		
		StandardEnemyCount -= 1
	
	# Spawns the room-specific enemies specified in the dictionary
	for n in PathManager.MapNodes:
		if n is RoomEnemySpawn:
			var spawner : RoomEnemySpawn = n as RoomEnemySpawn
			if RoomEnemies.has(spawner.type):
				var p: PackedScene = RoomEnemies.get(spawner.type)
				instance = p.instantiate() as Node3D
				add_child(instance)
				instance.scale = Vector3(0.5, 0.5, 0.5)
				instance.global_position = spawner.position
			else:
				print("No such enemy exists, check typo")
	pass

class_name EnemySpawner extends Node

# Spawns

@export var StandardEnemies : Array[PackedScene]

@export var RoomEnemies: Dictionary[String,PackedScene]

@export var StandardEnemyCount : int = 4

var diffuclty_scaling: int = 4

@export var PathManager: AStarManager

@onready var AStar: AStar3D = AStarManager.AStar

var instance : EnemyAI

func spawn() -> void:
	#reset_spawner()
	while StandardEnemyCount > 0:
		var nextEnemy: int = randi_range(0, StandardEnemies.size() - 1)
		var nextSpawnID: int = randi_range(0, AStar.get_point_count() - 1)
		var p : PackedScene = StandardEnemies[nextEnemy]
		instance = p.instantiate() as Node3D
		add_child(instance)
		instance.scale = Vector3(0.5, 0.5, 0.5)
		instance.global_position = AStar.get_point_position(nextSpawnID) + Vector3.UP
		
		print("Spawning at: ", AStar.get_point_position(nextSpawnID))
		
		instance.spawnReady()
		
		instance.begin = true
		
		instance.add_to_group("Opp")
		
		StandardEnemyCount -= 1
	
	# Spawns the room-specific enemies specified in the dictionary
	for n in get_tree().get_nodes_in_group("RoomOppSpawns"):
		if n is RoomEnemySpawn:
			print("Room Enemy Spawn Point located")
			var spawner : RoomEnemySpawn = n as RoomEnemySpawn
			if RoomEnemies.has(spawner.type):
				var p: PackedScene = RoomEnemies.get(spawner.type)
				var i: RoomEnemyAI = p.instantiate() as RoomEnemyAI
				add_child(i)
				i.scale = Vector3(0.5, 0.5, 0.5)
				i.global_position = spawner.global_position + Vector3.UP
				i.home = spawner.global_position
				print(spawner.dropPoint.global_position)
				i.drop = spawner.dropPoint.global_position
				
				print("Spawning room enemy at: ", spawner.global_position)
				
				i.spawnReady()
				
				i.begin = true
				
				i.add_to_group("Opp")

			else:
				print("No such enemy exists, check typo")
	
	await get_tree().process_frame
	await get_tree().process_frame
	await get_tree().process_frame
	
	for c1 in get_children():
		for c2 in get_children():
			var child : CharacterBody3D = c1 as CharacterBody3D
			var ignore : CharacterBody3D = c2 as CharacterBody3D
			child.add_collision_exception_with(ignore)
	#sEngine.time_scale = 0.01
	pass

func reset_spawner() -> void:
	diffuclty_scaling += 2
	StandardEnemyCount = diffuclty_scaling
	for o in get_tree().get_nodes_in_group("Opp") :
		o.free()

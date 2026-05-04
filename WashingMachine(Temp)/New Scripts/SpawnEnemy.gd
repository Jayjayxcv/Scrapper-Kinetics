class_name SpawnEnemy extends Node

@export var prefab: PackedScene
var instance: Node3D

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("spawnEnemyTest") && multiplayer.is_server()): 
		print("yes")
		spawn_wash.rpc()

@rpc("call_local")
func spawn_wash() -> void:
	instance = prefab.instantiate() as Node3D
	add_child(instance)
	instance.scale = Vector3(0.5, 0.5, 0.5)
	instance.global_position = Vector3(0.0, 1.0, 0.0)

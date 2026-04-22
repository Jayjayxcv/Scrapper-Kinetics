extends Node

@export var prefab: PackedScene
var instance: Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if (Input.is_action_just_pressed("spawnEnemyTest")): 
		print("yes")
		instance = prefab.instantiate() as Node3D
		add_child(instance)
		instance.scale = Vector3(0.75, 0.75, 0.75)
		instance.global_position = Vector3(0.0, 1.0, 0.0)

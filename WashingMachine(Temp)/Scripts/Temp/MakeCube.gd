extends Node

@export var cube: PackedScene

var instance: Node3D
var instances: Array[Node3D]

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_pressed("move_forward"):
		instance = cube.instantiate() as Node3D
		add_child(instance)
		instances.append(instance)
		instance.global_position = Vector3(0.0, 2.25, 5.0)
		
	if Input.is_action_pressed("move_back"):
		for i in instances:
			if (is_instance_valid(i)):
				i.queue_free()

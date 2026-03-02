extends Task

class_name Enemy_WM_Attack

@export var projectile: PackedScene

var instance: RigidBody3D

func run() -> void:
	var animator: WMAnimatorManager = %Enemy_WashingMachine as WMAnimatorManager
	if (animator != null):
		animator.playAnim("WashingMachine/WasherWalk")
	
func attack() -> void:
	instance = projectile.instantiate() as RigidBody3D
	add_child(instance)
	#instance.global_position = ((self as Node) as RigidBody3D).global_position
	#instance.global_rotation = ((self as Node) as RigidBody3D).global_rotation
	instance.linear_velocity = Vector3.FORWARD * 50
	success()

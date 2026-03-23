class_name EnemyAttack extends EnemyAnimationPlayer

@export var projectile: PackedScene
@export var spawnPoint: Node3D

var instance: RigidBody3D

func tick(actor: Node, blackboard: Blackboard) -> int:
	Animation_Controller.idle = false
	Animation_Controller.spotEnemy = true
	
	if (AnimationFinished):
		AnimationFinished = false
		return SUCCESS
	else:
		return RUNNING

func attack() -> void:
	instance = projectile.instantiate() as RigidBody3D
	add_child(instance)
	instance.global_position = spawnPoint.global_position
	instance.global_rotation = spawnPoint.global_rotation
	#instance.global_position = ((self as Node) as RigidBody3D).global_position
	#instance.global_rotation = ((self as Node) as RigidBody3D).global_rotation
	instance.linear_velocity = Vector3.FORWARD * 50
	return

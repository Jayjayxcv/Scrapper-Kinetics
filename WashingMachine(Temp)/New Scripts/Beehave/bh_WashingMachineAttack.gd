##Attacks the closest target within the attack area

class_name WashingMachineAttack extends EnemyAI_ActionLeaf


@export var stats: EnemyAI

var AnimationFinished: bool = false

var instance: RigidBody3D

func tick(actor: Node, blackboard: Blackboard) -> int:
	stats.isSearching = false
	
	stats.target_velocity = Vector3.ZERO
	if (!AnimationFinished):
		#print("starting animation")
		stats.Animation_Controller.idle = false
		stats.Animation_Controller.spotEnemy = true
		return RUNNING
	else:
		AnimationFinished = false
		return SUCCESS
	
func attack() -> void:
	instance = stats.projectile.instantiate() as RigidBody3D
	add_child(instance)
	instance.global_position = stats.pivot.global_position
	instance.global_rotation = stats.pivot.global_rotation
	#instance.global_position = ((self as Node) as RigidBody3D).global_position
	#instance.global_rotation = ((self as Node) as RigidBody3D).global_rotation
	instance.linear_velocity = instance.basis * Vector3.FORWARD * 50
	print ("Attack")
	
func finishAnim() -> void:
	print("Finish Animation")
	stats.Animation_Controller.idle = true
	stats.Animation_Controller.spotEnemy = false
	AnimationFinished = true

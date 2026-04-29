##Attacks the closest target within the attack area

class_name WashingMachineAttack extends EnemyAI_ActionLeaf

@export var stats: WashingMachineAI

var AnimationFinished: bool = false

var instance: ClothingProjectile

func tick(actor: Node, blackboard: Blackboard) -> int:
	stats.isSearching = false
	
	stats.target_velocity = Vector3.ZERO
	if (!AnimationFinished):
		#print("starting animation")
		#stats.Animation_Controller.idle = false
		#stats.Animation_Controller.spotEnemy = true
		
		start_anim.rpc()
		
		return RUNNING
	else:
		AnimationFinished = false
		return SUCCESS
	
func attack() -> void:
	instance = stats.projectile.instantiate() as ClothingProjectile
	add_child(instance)
	instance.startPos = stats.pivot.global_transform
	instance.add_collision_exception_with(stats)
	#instance.global_rotation = stats.pivot.rotation
	#instance.linear_velocity = instance.basis * Vector3.FORWARD * 50
	print ("Attack")
	instance.fire()
	


@rpc("call_local")
func start_anim() -> void:
	stats.Animation_Controller.idle = false
	stats.Animation_Controller.spotEnemy = true

func finishAnim() -> void:
	print("Finish Animation")
	stats.Animation_Controller.idle = true
	stats.Animation_Controller.spotEnemy = false
	AnimationFinished = true

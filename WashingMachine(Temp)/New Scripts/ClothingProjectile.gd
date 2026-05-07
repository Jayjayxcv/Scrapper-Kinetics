class_name ClothingProjectile extends SoftBody3D

@export var collider : Area3D

var startPos : Transform3D

var fireDirection : Vector3 = Vector3.ZERO

var fired: bool = false

#var dangerous: bool = false

var timeCreated : int

func _enter_tree() -> void:
	timeCreated = Time.get_ticks_msec()
	pass

func _process(delta: float) -> void:
	if (Time.get_ticks_msec() - timeCreated > 5000):
		#print("goodbye")
		queue_free()
	
	
	if (fired):
		apply_central_impulse(fireDirection * 25)
		fired = false
	
	#if collider.has_overlapping_bodies():
		#print("A")
		#if (Time.get_ticks_msec() - timeCreated < 1000):
			#print("collided")
			#
	

func fire() -> void:
	global_transform = startPos
	fireDirection = -global_transform.basis.z
	print (fireDirection)
	rotation.x = rotation.x + randf_range(0, 1)
	rotation.y = rotation.y + randf_range(0, 1)
	rotation.z = rotation.z + randf_range(0, 1)
	fired = true
	#dangerous = true
	

func _attempt_damage(area: Area3D) -> void:
	print(area.name)
	if area is PlayerHurtbox:
		var playerHB: PlayerHurtbox = area as PlayerHurtbox
		playerHB.playerHurt(20)
	

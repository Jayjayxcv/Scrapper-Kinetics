class_name TurnTowardsTarget extends EnemyAI_ActionLeaf

@export var stats: EnemyAI
@onready var attack: Area3D = stats.attack

var shortest: Vector3

var canReset: bool = true

func tick(actor: Node, blackboard: Blackboard) -> int:
	#print("TurnTowards ticked")
	
	if (attack.has_overlapping_bodies()):
		var n: Node3D = attack.get_overlapping_bodies()[0]
			#print(n.name)
			
		if (stats.attackTurning):
			var l: Vector3 = n.global_position
			#print(l)
			
			stats.pivot.look_at(Vector3(l.x, stats.pivot.global_position.y, l.z))
			#print(stats.pivot.rotation)


	if (canReset && !stats.attackTurning):
		canReset = false
		stats.attackTurning = true

	return RUNNING

func stopTurn() -> void:
	print("Stop Looking")
	stats.attackTurning = false

func reset() -> void:
	canReset = true

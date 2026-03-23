class_name TurnTowardsTarget extends EnemyAI_ActionLeaf

@export var stats: EnemyAI
@onready var attack: Area3D = stats.attack

var shortest: Vector3

var canReset: bool = true

var attackTurning: bool = false


func tick(actor: Node, blackboard: Blackboard) -> int:
	
	shortest = Vector3.INF
	#findClosest()
	if (attack.has_overlapping_bodies()):
		var n: Node3D = attack.get_overlapping_bodies()[0]
			#print(n.name)
		"""
		var distance: float = stats.transform.origin.distance_to(shortest)
		var tempDistance: float = stats.transform.origin.distance_to(n.global_position)

		if (tempDistance < distance):
			shortest = n.global_position
			print(shortest)
		stats.look = shortest"""
			
		if (attackTurning):
			stats.look = n.global_position
			print(stats.look)

	if (canReset):
		canReset = false
		attackTurning = true

	"""if (stats.attackTurning):
		if (shortest != Vector3.INF):
			stats.look = shortest"""
	return RUNNING

func stopTurn() -> void:
	print("Stop Looking")
	attackTurning = false

func reset() -> void:
	canReset = true

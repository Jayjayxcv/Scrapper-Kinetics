##Sets the destination to the position of the object detected in its sight, returns [code]SUCCESS[/code] if successful
##Returns [code]FAILURE[/code] otherwise

class_name FindSightPathNode extends EnemyAI_ActionLeaf

@export var stats: EnemyAI

@onready var sight: Area3D = stats.sight
@onready var transform: Transform3D = stats.transform


func tick(actor: Node, blackboard: Blackboard) -> int:
	#print("FindSight Ticked")
	
	if (sight.has_overlapping_bodies()):
		
		stats.start = stats.transform.origin
		var shortest: Vector3 = Vector3.INF
		
		for n in sight.get_overlapping_bodies():
			#print(n.name)
			var distance: float = stats.transform.origin.distance_to(shortest)
			var tempDistance: float = stats.transform.origin.distance_to(n.global_position)
			
			if (tempDistance < distance):
				shortest = n.global_position
				
		stats.destination = shortest
		return SUCCESS
	else:
		return FAILURE

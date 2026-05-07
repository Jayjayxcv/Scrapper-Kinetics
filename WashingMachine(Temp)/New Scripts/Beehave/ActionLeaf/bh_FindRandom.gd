##Sets the destination to the position of a random PathingNode, returns [code]SUCCESS[/code] if successful
##Returns [code]FAILURE[/code] otherwise

class_name FindRandomPathNode extends EnemyAI_ActionLeaf

@export var stats: EnemyAI

@onready var roamNodes: AStar3D = stats.roamNodes
@onready var transform: Transform3D = stats.transform


func tick(actor: Node, blackboard: Blackboard) -> int:
	#print("FindRandom Ticked")
	
	stats.start = stats.transform.origin
	
	var pointCount: int = stats.roamNodes.get_point_count()
	
	var destinationID: int = randi_range(0, pointCount - 1)
	if (destinationID != -1):
		stats.destination = stats.roamNodes.get_point_position(destinationID)
		#print(destination)
		return SUCCESS
	else:
		for n in stats.roamNodes.get_point_count():
			stats.roamNodes.set_point_disabled(n, false)
		return FAILURE

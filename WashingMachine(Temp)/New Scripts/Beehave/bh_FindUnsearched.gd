##Sets the destination to the position of the nearest unsearched PathingNode, returns [code]SUCCESS[/code] if successful
##Returns [code]FAILURE[/code] otherwise

class_name FindUnsearchedPathNode extends EnemyAI_ActionLeaf

@export var stats: EnemyAI

@onready var roamNodes: AStar3D = stats.roamNodes
@onready var transform: Transform3D = stats.transform


func tick(actor: Node, blackboard: Blackboard) -> int:
	#print("FindUnsearched Ticked")
	
	stats.start = stats.transform.origin
	var destinationID: int = stats.roamNodes.get_closest_point(stats.start)
	if (destinationID != -1):
		stats.destination = stats.roamNodes.get_point_position(destinationID)
		#print(destination)
		return SUCCESS
	else:
		for n in stats.roamNodes.get_point_count():
			stats.roamNodes.set_point_disabled(n, false)
		return FAILURE

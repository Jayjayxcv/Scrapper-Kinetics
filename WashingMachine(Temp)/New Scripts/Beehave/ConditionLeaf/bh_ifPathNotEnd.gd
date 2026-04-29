##Returns [code]SUCCESS[/code] if the end of the given Node Path has not been reached
##Returns [code]FAILURE[/code] otherwise

class_name ifNodePathContinues extends EnemyAI_ConditionLeaf

@export var stats: EnemyAI


func tick(actor: Node, blackboard: Blackboard) -> int:
	#print("PathNotEnd Ticked")
	#print("Index: ", stats.pathIndex, ". Size: ", stats.Path.size())
	if (stats.pathIndex < stats.Path.size()):
		return SUCCESS
	else:
		#print("Disabling")
		var destinationID: int = stats.roamNodes.get_closest_point(stats.destination)
		stats.roamNodes.set_point_disabled(destinationID)
		stats.pathIndex = 0
		return FAILURE

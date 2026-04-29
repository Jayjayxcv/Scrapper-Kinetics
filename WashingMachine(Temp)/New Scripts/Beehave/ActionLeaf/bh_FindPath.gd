##Finds the path from the current position to the given destination, returns [code]SUCCESS[/code] if found
##Returns [code]FAILURE[/code] otherwise

class_name FindNodePath extends EnemyAI_ActionLeaf

@export var stats: EnemyAI

@onready var AStar: AStar3D = stats.AStar
@onready var transform: Transform3D = stats.transform

func tick(actor: Node, blackboard: Blackboard) -> int:
	#print("PathFinder Ticked")
	
	var startID: int = stats.AStar.get_closest_point(stats.start)
	var nearestToDestinationID: int = stats.AStar.get_closest_point(stats.destination)

	stats.Path = stats.AStar.get_point_path(startID, nearestToDestinationID)

	#print (stats.Path)
	
	if (stats.Path.size() > 1):
		var v1: int = stats.AStar.get_closest_point(stats.start)
		var v2: int = stats.AStar.get_closest_point(stats.destination)
		stats.pathf.findPath(v1, v2)
		
	if (startID == -1 || stats.Path == null):
		return FAILURE
	else:
		if (stats.destination.distance_to(stats.AStar.get_point_position(nearestToDestinationID)) > 0.1):
			stats.Path.append(stats.destination)
			pass
		return SUCCESS

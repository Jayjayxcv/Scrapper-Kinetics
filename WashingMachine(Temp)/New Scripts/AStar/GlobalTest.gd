class_name GlobalTest extends Node

var AStarID: int = 0
var AStar: AStar3D = AStar3D.new()

func newID() -> int:
	AStarID += 1
	return AStarID
	
func resetID() -> void:
	AStarID = 0

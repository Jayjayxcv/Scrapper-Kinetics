class_name EnemyWander extends EnemyAnimationPlayer

func tick(actor: Node, blackboard: Blackboard) -> int:
	Animation_Controller.spotEnemy = false
	Animation_Controller.idle = true
	
	#add pathfinding
	var star: AStar3D = AStar3D.new()
	
	
	
	
	if (AnimationFinished):
		AnimationFinished = false
		return SUCCESS
	else:
		return RUNNING

class_name ifChildLost extends EnemyAI_ConditionLeaf

@export var stats: MotherAlienAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	if (stats.checkChildLost()):
		return SUCCESS
	else:
		return FAILURE

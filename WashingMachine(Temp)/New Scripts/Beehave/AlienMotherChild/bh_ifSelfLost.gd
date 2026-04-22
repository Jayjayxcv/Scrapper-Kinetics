class_name ifSelfChildLost extends EnemyAI_ConditionLeaf

@export var stats: ChildAlienAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	if (stats.lost):
		return SUCCESS
	else:
		return FAILURE

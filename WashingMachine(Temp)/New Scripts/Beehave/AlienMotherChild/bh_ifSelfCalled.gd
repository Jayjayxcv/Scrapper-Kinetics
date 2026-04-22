class_name ifSelfChildCalled extends EnemyAI_ConditionLeaf

@export var stats: ChildAlienAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	if (stats.called):
		print("Called")
		return SUCCESS
	else:
		return FAILURE

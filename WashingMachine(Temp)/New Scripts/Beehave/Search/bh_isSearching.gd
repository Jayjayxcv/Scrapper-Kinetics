class_name isSearching extends EnemyAI_ConditionLeaf

@export var stats: EnemyAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	if (stats.isSearching):
		return SUCCESS
	else:
		return FAILURE

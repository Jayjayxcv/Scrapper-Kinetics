class_name FindHomePathNode extends EnemyAI_ActionLeaf

@export var stats: ShovelManAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	stats.start = stats.transform.origin
	stats.destination = stats.home
	return SUCCESS

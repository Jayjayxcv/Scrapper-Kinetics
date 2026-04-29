class_name EndSearch extends EnemyAI_ActionLeaf

@export var stats: EnemyAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	print("ending search")
	stats.isSearching = false
	return SUCCESS

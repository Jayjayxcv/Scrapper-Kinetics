class_name StartSearch extends EnemyAI_ActionLeaf

@export var stats: EnemyAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	print("starting search")
	
	stats.isSearching = true
	return SUCCESS

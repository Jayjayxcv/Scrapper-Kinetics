class_name EnemyStart extends EnemyAI_ConditionLeaf

@export var stats: EnemyAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	if (stats.begin && multiplayer.is_server()):
		print("Enemy begins")
		return SUCCESS
	else:
		return FAILURE

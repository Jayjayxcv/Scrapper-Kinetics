class_name MotherCallChild extends EnemyAI_ActionLeaf

@export var stats: MotherAlienAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	stats.callChild()
	
	print("call")
	return SUCCESS

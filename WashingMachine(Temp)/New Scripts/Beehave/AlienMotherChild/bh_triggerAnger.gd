class_name TriggerAnger extends EnemyAI_ActionLeaf

@export var stats: MotherAlienAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	print("Mother Angry")
	
	stats.angry = true
	stats.lastAnger = Time.get_ticks_msec()
	
	return SUCCESS

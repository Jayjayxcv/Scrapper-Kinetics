##Sets the destination to the position of the object detected in its sight, returns [code]SUCCESS[/code] if successful
##Returns [code]FAILURE[/code] otherwise

class_name ChildFoundMother extends EnemyAI_ActionLeaf

@export var stats: ChildAlienAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	if (stats.lost):
		stats.lost = false
		stats.lastFoundMother = Time.get_ticks_msec()
		print("Found Mother")
	else:
		if (!stats.lost && Time.get_ticks_msec() - stats.LostTimerMS > stats.lastFoundMother):
			print("Baby is lost again")
			stats.lost = true
	stats.called = false
	return SUCCESS

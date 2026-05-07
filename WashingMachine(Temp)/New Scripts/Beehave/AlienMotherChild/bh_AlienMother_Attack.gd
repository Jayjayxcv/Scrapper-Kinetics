class_name MotherAlienAttack extends EnemyAI_ActionLeaf

@export var stats : EnemyAI

func tick(actor: Node, blackboard: Blackboard) -> int:
	if (stats.attack.has_overlapping_bodies() and Time.get_ticks_msec() - stats.lastAttack > stats.attackIntervalMS):
		for box: Node3D in stats.attack.get_overlapping_bodies():
			if (box is Character):
				var p: Character = stats.attack.get_overlapping_bodies()[0] as Character
				p.playerHurt(stats.damage)
				stats.lastAttack = Time.get_ticks_msec()
		return SUCCESS
	else:
		return FAILURE

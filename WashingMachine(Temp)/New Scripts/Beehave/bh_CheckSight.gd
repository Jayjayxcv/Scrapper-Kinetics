class_name EnemyCheckSight extends ConditionLeaf

@export var sight: Area3D

func tick(_actor:Node, _blackboard:Blackboard) -> int:
	if sight.has_overlapping_bodies():
		return SUCCESS
	else:
		return FAILURE
		

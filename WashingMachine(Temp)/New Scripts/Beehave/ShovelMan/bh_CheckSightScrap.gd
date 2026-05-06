##Checks the given Area3D, returning [code]SUCCESS[/code] if it overlaps with a player
##Returns [code]FAILURE[/code] otherwise

class_name CheckSightScrap extends EnemyAI_ConditionLeaf

@export var stats: ShovelManAI
@onready var sight: Area3D = stats.ScrapSight

func tick(_actor:Node, _blackboard:Blackboard) -> int:
	#return FAILURE
	if sight.has_overlapping_bodies():
		#print ("SIGHT")
		return SUCCESS
	else:
		return FAILURE
	#return FAILURE

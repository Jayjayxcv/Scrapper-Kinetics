##Checks the given Area3D, returning [code]SUCCESS[/code] if it overlaps with a player
##Returns [code]FAILURE[/code] otherwise

class_name CheckChildSight extends EnemyAI_ConditionLeaf

@export var stats: MotherAlienAI
@onready var sight: Area3D = stats.childSight

func tick(_actor:Node, _blackboard:Blackboard) -> int:
	#return FAILURE
	if sight.has_overlapping_bodies():
		#print ("SIGHT")
		return SUCCESS
	else:
		return FAILURE
	#return FAILURE

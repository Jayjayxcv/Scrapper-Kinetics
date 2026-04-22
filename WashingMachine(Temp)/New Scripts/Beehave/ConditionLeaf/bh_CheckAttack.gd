##Checks the given Area3D, returning [code]SUCCESS[/code] if it overlaps with a player
##Returns [code]FAILURE[/code] otherwise

class_name CheckAttackArea extends EnemyAI_ConditionLeaf

@export var stats: EnemyAI
@onready var attack: Area3D = stats.attack

func tick(_actor:Node, _blackboard:Blackboard) -> int:
	#print("Checking Attack")
	#return FAILURE
	if attack.has_overlapping_bodies():
		#print ("ATTACK")
		return SUCCESS
	else:
		return FAILURE
	#return FAILURE

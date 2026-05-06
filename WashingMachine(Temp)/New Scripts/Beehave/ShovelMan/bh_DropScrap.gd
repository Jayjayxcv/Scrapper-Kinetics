class_name ScrapDrop extends EnemyAI_ActionLeaf

@export var stats: ShovelManAI

var instance: Node3D

func tick(_actor:Node, _blackboard:Blackboard) -> int:
	#return FAILURE
	stats.scrap.process_mode = Node.PROCESS_MODE_INHERIT
	stats.scrap.visible = true
	stats.scrap.global_position = stats.drop
	
	stats.inventoryCount -= 1
	
	return SUCCESS
	#return FAILURE

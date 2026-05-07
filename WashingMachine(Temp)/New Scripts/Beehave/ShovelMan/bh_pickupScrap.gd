class_name ScrapPickup extends EnemyAI_ActionLeaf

@export var stats: ShovelManAI
@onready var sight: Area3D = stats.ScrapSight


func tick(_actor:Node, _blackboard:Blackboard) -> int:
	#return FAILURE
	if sight.has_overlapping_bodies() and stats.inventoryCount < 1:
		
		stats.inventoryCount += 1
		stats.scrap = sight.get_overlapping_bodies()[0]
		stats.scrap.process_mode = Node.PROCESS_MODE_DISABLED
		stats.scrap.visible = false
		#print("Picked up Scrap")
		return SUCCESS
	else:
		return FAILURE
	#return FAILURE

class_name EnemyWashingMachineAnimationController extends EnemyAnimationController

@export var animation_tree: AnimationTree
#@onready var washingMachine : 

func _process(delta: float) -> void:
	
	animation_tree.set("parameters/conditions/reset", idle)
	
	animation_tree.set("parameters/conditions/spotPlayer", spotEnemy)

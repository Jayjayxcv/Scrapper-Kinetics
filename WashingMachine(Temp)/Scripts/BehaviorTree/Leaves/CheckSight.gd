extends Task

class_name old_CheckSight

@export var sight: Area3D

var animator: WMAnimatorManager

func _ready() -> void:
	animator = %Enemy_WashingMachine as WMAnimatorManager

func run() -> void:
	if sight.has_overlapping_bodies():
		if (animator != null):
			animator.playAnim("WashingMachine/WasherAttack")
	else:
		fail()
		
func finishAnim() -> void:
	success()

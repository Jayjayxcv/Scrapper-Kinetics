extends Task

class_name Enemy_WM_Wander

var animator: WMAnimatorManager

func _ready() -> void:
	animator = %Enemy_WashingMachine as WMAnimatorManager

func run() -> void:
	wander()
	
func wander() -> void:
	#var animator: WMAnimatorManager = %Enemy_WashingMachine as WMAnimatorManager
	if (animator != null):
		animator.playAnim("WashingMachine/WasherWalk") 

func finishAnim() -> void:
	success()

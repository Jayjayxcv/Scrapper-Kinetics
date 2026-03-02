extends Node

class_name WMAnimatorManager

var animator: AnimationPlayer

func _ready() -> void:
	animator = $WashingMachineAnimator as AnimationPlayer

func playAnim(anim: String) -> void:
	print("Playing " + anim)
	animator.play(anim)

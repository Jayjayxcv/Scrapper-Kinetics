class_name EnemyAnimationPlayer extends ActionLeaf

#Behavior Tree nodes should inherit from this class
#if they need to play an animation

@export var Animation_Controller: EnemyAnimationController

var AnimationFinished: bool

func finishAnim()-> void:
	AnimationFinished = true
	pass

class_name sliding_door extends Node3D
@export var open: bool = false; #controls door state
@onready var start_pos: Transform3D = transform
@onready var animationStates: AnimationTree = $AnimationTree
func _process(_delta: float) -> void:
		if open:
			animationStates["parameters/conditions/closing"] = false
			animationStates["parameters/conditions/opening"] = true
			animationStates["parameters/conditions/powered"] = true
		elif !open:
			animationStates["parameters/conditions/closing"] = true
			animationStates["parameters/conditions/opening"] = false
func control_door() -> void:
		open = !open;

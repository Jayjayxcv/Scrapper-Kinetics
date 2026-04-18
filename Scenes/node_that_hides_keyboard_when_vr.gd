extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !GameManager.is_vr:
		var parent: CanvasLayer = get_parent()
		parent.hide()

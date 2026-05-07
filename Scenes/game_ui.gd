extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.rooms_generated.connect(_mobile_ui)
	

func _mobile_ui() -> void:
	if OS.has_feature("mobile"):
		show()

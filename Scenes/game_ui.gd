extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.host_starting_game.connect(_mobile_ui)
	GameManager.game_started.connect(_mobile_ui)

func _mobile_ui() -> void:
	if OS.has_feature("mobile"):
		show()

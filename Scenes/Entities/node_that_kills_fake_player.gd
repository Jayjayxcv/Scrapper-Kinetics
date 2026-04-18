extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.game_started.connect(_kill_player)
	GameManager.host_starting_game.connect(_kill_player)

func _kill_player() -> void:
	$"..".queue_free()

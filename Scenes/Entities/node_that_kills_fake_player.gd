extends Node


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	GameManager.game_started.connect(_kill_player)
	#GameManager.host_starting_game.connect(_kill_player)

func _kill_player() -> void:
	_kill_with_fire.rpc()

@rpc("any_peer","call_local","reliable")
func _kill_with_fire() -> void:
	var fake_player: XROrigin3D = $"../GameWorld/VrStuff/XROrigin3D"
	if fake_player != null:
		fake_player.queue_free()

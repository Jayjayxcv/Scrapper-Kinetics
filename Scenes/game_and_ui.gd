extends Node

@onready var world: World = %GameWorld

func _on_lobby_started_game() -> void:
	_spawn_players()

func _spawn_players() -> void:
	world.spawn_player(1)
	
	for peer: int in multiplayer.get_peers():
		world.spawn_player(peer)
	

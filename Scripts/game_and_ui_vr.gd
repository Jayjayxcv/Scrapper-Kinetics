extends Node
class_name GameAndUiVr


@export var world: World
var vr_lobby: Lobby
var connection_manager: ConnectionManager


func _on_lobby_started_game() -> void:
	print("test")
	var new_seed: int = randi()
	_spawn_world.rpc(new_seed)
	_spawn_players()

func _spawn_players() -> void:
	world.spawn_player(1, GameManager.players_info[1])
	
	for peer: int in multiplayer.get_peers():
		world.spawn_player(peer, GameManager.players_info[peer])
	
	

@rpc("any_peer","call_local")
func _spawn_world(seed: int) -> void:
	world.spawn_rooms(seed)

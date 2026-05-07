extends Node

signal game_started
signal quit_game
signal rooms_generated

signal host_starting_game

signal client_ready
# array with 0: player_name 1: vr_status
var client_player_info: Array = ["Player", false]

var client_hand: Node3D 

var is_vr: bool = false

var quest_done: bool = false
var dead: bool = false

@export var players_info: Dictionary[int, Array]
func _ready() -> void:
	multiplayer.peer_connected.connect(
		func(pid: int) -> void:
			_reg_new_player.rpc_id(pid, client_player_info)
	)
	
@rpc("any_peer","call_local", "reliable")
func _reg_new_player(new_player_info: Array) -> void:
	var new_player_id: int = multiplayer.get_remote_sender_id()
	GameManager.players_info[new_player_id] = new_player_info
	print("new player added")
	client_ready.emit(new_player_id)

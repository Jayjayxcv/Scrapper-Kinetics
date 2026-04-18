extends Control
class_name LobbyReal

@export var host_controls: Array[Control] = []

@export var player_card: PackedScene
@export var player_cards: HBoxContainer

func _ready() -> void:
	host_controls.append($Centered/Controls/Start)

func setup_screen() -> void:

	if multiplayer.get_unique_id() != 1:
		for c: Control in host_controls:
			c.hide()
	else:
		var pc: VBoxContainer = player_card.instantiate()
		var name_tag: Label = pc.get_child(1) 
		name_tag.text = GameManager.client_player_info[0]
		pc.name = "1"
		
		GameManager.players_info[multiplayer.get_unique_id()] = GameManager.client_player_info
		player_cards.add_child(pc)
		
		GameManager.client_ready.connect(
			func(id: int) -> void:
				var client_pc: VBoxContainer =player_card.instantiate()
				var client_name_tag: Label = client_pc.get_child(1) 
				
				client_pc.name = str(id)
				client_name_tag.text = GameManager.players_info[id][0]
				player_cards.add_child(client_pc)
				
		)
		
		multiplayer.peer_disconnected.connect(
			func(id: int) -> void:
				var client_pc: VBoxContainer = player_cards.get_node(str(id))
				client_pc.queue_free()
		)
	if multiplayer.multiplayer_peer is NodeTunnelPeer:
		var node_tunnel_peer: NodeTunnelPeer = multiplayer.multiplayer_peer
		var room_code: Label = $TitleMargin/VBoxContainer/RoomCode
		room_code.text = str("Room Code: ") + str(node_tunnel_peer.room_id)
	
	


func _on_visibility_changed() -> void:
	if visible:
		setup_screen()


func _on_start_pressed() -> void:
	print("starting game")
	GameManager.game_started.emit()
	_inform_clients()


func _on_quit_pressed() -> void:
	multiplayer.multiplayer_peer.close()
	GameManager.quit_game.emit()


@rpc("any_peer")
func _inform_clients() -> void:
	GameManager.host_starting_game.emit()

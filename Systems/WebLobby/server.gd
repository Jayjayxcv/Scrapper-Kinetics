extends Node

var characters: String = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"

var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new() 
var users: Dictionary = {}
var lobbies: Dictionary[String,Lobby]  = {}
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	peer.connect("peer_connected", peer_connected)
	peer.disconnect("peer_disconnected", peer_disconnected)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	peer.poll()
	if peer.get_available_packet_count() > 0:
		var packet: PackedByteArray = peer.get_packet()
		if packet != null:
			var dataString: String = packet.get_string_from_utf8()
			var data: Dictionary = JSON.parse_string(dataString)
			print(data)
			
			if data.message == MessageUtils.Message.LOBBY:
				join_lobby(data)
				
			if data.message == MessageUtils.Message.OFFER || data.message == MessageUtils.Message.ANSWER || data.message == MessageUtils.Message.CANADIDATE:
				print("source id is " + str(data.orgPeer) + "Message Data" + data.)
				send_to_player(data.id as int, data)

func start_server() -> void:
	peer.create_server(8915)
	print("Started Server")

func join_lobby(lobby_data: Dictionary) -> void:
	var result: String = ""
	if lobby_data.lobby_value == "":
		lobby_data.lobby_value  = _generate_random_string()
		print(lobby_data.lobby_value)
		lobbies[lobby_data.lobby_value] = Lobby.new(lobby_data.id as int)
	
	var player: Dictionary = lobbies[lobby_data.lobby_value].add_player(lobby_data.id as int, "employee")
	
	for p : int in lobbies[lobby_data.lobby_value].players:
		
		var data: Dictionary = {
			"message" : MessageUtils.Message.USERCONNECTED,
			"id" : lobby_data.id
		}
		send_to_player(p, data)
		
		var data2: Dictionary = {
			"message" : MessageUtils.Message.USERCONNECTED,
			"id" : p
		}
		send_to_player(lobby_data.id as int, data2)
		
		var lobby_info: Dictionary = {
			"message" : MessageUtils.Message.LOBBY,
			"players" : JSON.stringify(lobbies[lobby_data.lobby_value].players)
		}
		send_to_player(p, lobby_info)
	
	var data: Dictionary = {
		"message": MessageUtils.Message.USERCONNECTED,
		"id" : lobby_data.id as int,
		"host" : lobbies[lobby_data.lobby_value as String].host_id,
		"players" : lobbies[lobby_data.lobby_value as String].players[lobby_data.id as int],
		"lobby_value" : lobby_data.lobby_value,
	}
	
	send_to_player(lobby_data.id as int, data)

func _generate_random_string() -> String:
	var result: String = ""
	for i in range(32):
		var random_index: int = randi() % characters.length()
		result += characters[random_index]
	return result

func _on_start_server_pressed() -> void:
	start_server()


func _on_send_packet_2_pressed() -> void:
	var message: Dictionary = {
		"message" : MessageUtils.Message.OFFER,
		"data" : "test",
	}
	peer.put_packet(JSON.stringify(message).to_utf8_buffer())
	

func peer_connected(id: int) -> void:
	print("Peer Connected: " + str(id))
	users[id] = {
		"id" : id,
		"message" : MessageUtils.Message.ID,
	}
	peer.get_peer(id).put_packet(JSON.stringify(users[id]).to_utf8_buffer())

func peer_disconnected() -> void:
	pass
	
func send_to_player(user_id: int, data: Dictionary) -> void:
	peer.get_peer(user_id).put_packet(JSON.stringify(data).to_utf8_buffer())

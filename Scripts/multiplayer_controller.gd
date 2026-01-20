extends Control

@export var Address: String = "127.0.0.1"
@export var port: int = 8910
var peer: ENetMultiplayerPeer

@onready var NameInput: LineEdit = $Name

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	multiplayer.peer_connected.connect(peer_connected)
	multiplayer.peer_disconnected.connect(peer_disconnected)
	multiplayer.connected_to_server.connect(connected_to_server)
	multiplayer.connection_failed.connect(connection_failed)

@rpc("any_peer","call_local")
func start_game() -> void:
	var scene: Node = preload("res://Scenes/main_scene.tscn").instantiate()
	get_tree().root.add_child(scene)
	self.hide()

# called from clients and server
func peer_connected(id: int) -> void:
	print("Player Connected " + str(id))

func peer_disconnected(id: int) -> void:
	print("Player Disonnected " + str(id))


# called from clients
func connected_to_server() -> void:
	print("Connected To Server!")
	send_player_information.rpc_id(1, NameInput.text, multiplayer.get_unique_id())
	
func connection_failed() -> void:
	print("Couldnt Connect")

@rpc("any_peer")
func send_player_information(name: String, id: int) -> void:
	if !GameManager.Players.has(id):
		
		if name.matchn("Employee") : 
			name = name + str(id)
		
		GameManager.Players[id] = {
			"name": name,
			"id": id,
		}
	
	if multiplayer.is_server():
		for PlayerID: int in GameManager.Players:
			send_player_information.rpc(GameManager.Players[PlayerID].name, PlayerID)

func _on_start_button_pressed() -> void:
	start_game.rpc()
	pass # Replace with function body.


func _on_join_button_pressed() -> void:
	peer = ENetMultiplayerPeer.new()
	peer.create_client(Address, port)
	peer.get_host().compress(ENetConnection.COMPRESS_RANGE_CODER)
	
	multiplayer.set_multiplayer_peer(peer)


func _on_host_button_pressed() -> void:
	peer = ENetMultiplayerPeer.new()
	var error: Error = peer.create_server(port, 8)
	
	if error != OK:
		print("cannot host: " + error_string(error))
		return
	
	peer.get_host().compress(ENetConnection.COMPRESS_RANGE_CODER)
	
	multiplayer.set_multiplayer_peer(peer)
	print("Waiting For Players!")
	send_player_information(NameInput.text, multiplayer.get_unique_id())

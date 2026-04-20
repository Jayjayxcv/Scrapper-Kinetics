class_name RelayConnectionManager
extends PanelContainer

signal server_created
signal server_joined


var peer: NodeTunnelPeer 

func _ready() -> void:
	peer = NodeTunnelPeer.new()
	var err: Error = peer.initialize("us_east.nodetunnel.io:8080", "ep6j93nndtu1l6h") as Error
	
	if err != Error.OK:
		print("Encountered error: " + str(err))

	multiplayer.multiplayer_peer = peer
	print("Authenticating")
#	await peer.authenticated
	print("Authenticated!")
	print(multiplayer.is_server())
	
#	peer.error.connect(
#	func(error_msg: String) -> void:
#		push_error("NodeTunnel Error: ", error_msg)
#	)
	
	
	


func _on_host_relay_pressed() -> void:
	
	host_new_room()
	await peer.room_connected
	server_created.emit()

func _on_join_pressed() -> void:
	var room_code: LineEdit = %RoomCode
	join_room(room_code.text)
	await peer.room_connected
	server_joined.emit()

func host_new_room() -> void:
	peer.host_room(true, "mask game room")
	
	print("Hosting room...")
	await peer.room_connected
	print("Connected to room: ", peer.room_id)
	print(multiplayer.get_unique_id())
	print(multiplayer.is_server())
	
func join_room(join_code: String) -> void:
	print(join_code)
	print(peer.get_rooms())
	peer.join_room(join_code)
	print("Joining room...")
	await peer.room_connected
	print("Connected to room: ", peer.room_id)
	print(multiplayer.get_unique_id())

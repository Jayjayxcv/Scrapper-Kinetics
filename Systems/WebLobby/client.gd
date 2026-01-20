extends Node

var peer: WebSocketMultiplayerPeer = WebSocketMultiplayerPeer.new()
var id: int = 0
var rtcPeer: WebRTCMultiplayerPeer = WebRTCMultiplayerPeer.new()

var host_id: int
var lobby_value: String = ""
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	peer.poll()
	if peer.get_available_packet_count() > 0:
		var packet: PackedByteArray = peer.get_packet()
		if packet != null:
			var dataString: String = packet.get_string_from_utf8()
			var data: Dictionary = JSON.parse_string(dataString)
			print(data)
			if data.message == MessageUtils.Message.ID :
				id = data.id
				print("My id is " + str(id))
				host_id = data.host
				
			elif data.message == MessageUtils.Message.USERCONNECTED :
				lobby_value = data.lobby_value
				#GameManager.Players[data.id] = data.players
				createPeer(data.id as int)
			elif data.message == MessageUtils.Message.LOBBY:
				GameManager.Players = JSON.parse_string(data.players as String)
			elif data.message == MessageUtils.Message.CANADIDATE:
				if rtcPeer.has_peer(data.orgPeer as int):
					print("Got Candididate: " + data.orgPeer + " my id is " + str(id))
					var wtrcpeer: WebRTCPeerConnection = rtcPeer.get_peer(data.orgPeer as int).connection
					wtrcpeer.add_ice_candidate(data.mid as String, data.index as int, data.sdp as String)
		

#create webrtc here
func createPeer(id: int) -> void:
	if id != self.id:
		var peer: WebRTCPeerConnection = WebRTCPeerConnection.new()
		peer.initialize({
			"iceServers" : [{"urls": ["stun:stun.l.google.com:19302"]}]
		})
		print("binding id " + str(id) + "my id is" + str(self.id))
		
		peer.session_description_created.connect(self.offer_created.bind(id))
		peer.ice_candidate_created.connect(self.ice_candidate_created.bind(id))
		
		rtcPeer.add_peer(peer, id)
		
		if !host_id < rtcPeer.get_unique_id():
			peer.create_offer()
		
		
		

func offer_created(type: Variant, data: Dictionary, id: int) -> void:
	if !rtcPeer.has_peer(id):
		return
	var other_rtc_connection: WebRTCPeerConnection = rtcPeer.get_peer(id).connection
	other_rtc_connection.set_local_description(type, data.sdp)
	
	if type == "offer":
		send_offer(id, data)
	else:
		send_answer(id, data)

func send_offer(id: int, data: Dictionary) -> void :
	var message: Dictionary = {
		"peer" : id,
		"org_peer" : self.id,
		"message" : MessageUtils.Message.OFFER,
		"data": data,
		"lobby": lobby_value
	}
	peer.put_packet(JSON.stringify(message).to_utf8_buffer())

func send_answer(id: int, data: Dictionary) -> void :
	var message: Dictionary = {
		"peer" : id,
		"org_peer" : self.id,
		"message" : MessageUtils.Message.ANSWER,
		"data": data,
		"lobby": lobby_value
	}
	peer.put_packet(JSON.stringify(message).to_utf8_buffer())

func ice_candidate_created(mid_name: String, index_name: String, sdp_name: String, id: int) -> void:
	var message: Dictionary = {
		"peer" : id,
		"org_peer" : self.id,
		"message" : MessageUtils.Message.CANADIDATE,
		"mid": mid_name,
		"index" : index_name,
		"sdp" : sdp_name,
		"lobby": lobby_value
	}
	peer.put_packet(JSON.stringify(message).to_utf8_buffer())

func connect_to_server(ip: String) -> void:
	peer.create_client("ws://127.0.0.1:8915")
	print("started client")

func _on_start_client_pressed() -> void:
	connect_to_server("poop")


func _on_send_packet_pressed() -> void:
	var message: Dictionary = {
		"message" : MessageUtils.Message.JOIN,
		"data" : "test",
	}
	var message_bytes: PackedByteArray = JSON.stringify(message).to_utf8_buffer()
	peer.put_packet(message_bytes)


func _on_join_lobby_pressed() -> void:
	var lobby_input: LineEdit = %LobbyInput
	var message: Dictionary = {
		"id" : id,
		"message": MessageUtils.Message.LOBBY,
		"name" : "employee",
		"lobby_value": lobby_input.text
	}
	peer.put_packet(JSON.stringify(message).to_utf8_buffer())
	

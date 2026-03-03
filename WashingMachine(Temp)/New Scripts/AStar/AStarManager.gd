class_name AStarManager extends Node

@export var room: RoomNodeManager

var mapNodeID: int = 0
var MapNodes: Array[PathingNode]

var AStar: AStar3D = AStar3D.new()

# Adds the nodes from a room to the AStar grid
func NewRoom(r: RoomNodeManager) -> void:
	for node in r.RoomNodes:
		var nextMapID: int = AStar.get_available_point_id()
		node.globalPathID = nextMapID
		AStar.add_point(nextMapID, node.location)
		MapNodes.append(node)
		print("Appending node with globalID: ", node.globalPathID, " localID: ", node.localPathID, " and location: ", node.location)
	for node in r.RoomNodes:
		for connection in node.connections:
			if (!AStar.are_points_connected(node.globalPathID, connection.globalPathID)):
				AStar.connect_points(node.globalPathID, connection.globalPathID)
				#print ("Connecting nodes with globalIDs: ", node.globalPathID, " and: ", connection.globalPathID)

# Finds the node with the associated globalID
func findNode(id: int) -> PathingNode:
	for n in MapNodes:
		if n.globalPathID == id:
			return n
	return null

# I dont know how to implement this one atm nor do i know if it will be useful
func findID(node: PathingNode) -> int:
	return 1



@export var marker: PackedScene = load("res://WashingMachine(Temp)/Scenes/node_markers.tscn")
var instance: Node3D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("move_forward"):
		markNodes()

func markNodes() -> void:
	for id in AStar.get_point_ids():
		instance = marker.instantiate()
		add_child(instance)
		instance.position = AStar.get_point_position(id)

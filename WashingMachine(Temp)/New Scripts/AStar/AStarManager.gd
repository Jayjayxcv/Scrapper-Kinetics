class_name AStarManager extends Node

var room: RoomNodeManager

var shown: bool = false

var mapNodeID: int = 0
var MapNodes: Array[PathingNode]

var EmptyDoors: Array[Marker3D]

static var AStar: AStar3D = AStar3D.new()

# Adds the nodes from a room to the AStar grid
func NewRoom(r: RoomNodeManager) -> void:
	for node in r.RoomNodes:
		var nextMapID: int = AStar.get_available_point_id()
		node.globalPathID = nextMapID
		AStar.add_point(nextMapID, node.global_position)
		MapNodes.append(node)
		#print("Appending node with globalID: ", node.globalPathID, " localID: ", node.localPathID, " and location: ", node.global_position)
	for node in r.RoomNodes:
		for connection: PathingNode in node.connections:
			#I beleive that the door duplicate code is adding in null items to arrays this is a nice fix for now 
			if connection == null:
				break
			if (!AStar.are_points_connected(node.globalPathID, connection.globalPathID) && node.globalPathID != connection.globalPathID):
				AStar.connect_points(node.globalPathID, connection.globalPathID)
				#print ("Connecting nodes with globalIDs: ", node.globalPathID, " and: ", connection.globalPathID)
		
		if (node is ExitNode):
			var exit: ExitNode = node as ExitNode
			var closeExit: int = AStar.get_closest_point(exit.ExitDoorPath.global_position)
			if (AStar.get_point_position(closeExit) - exit.ExitDoorPath.global_position).length() <= 0.5:
				AStar.connect_points(node.globalPathID, closeExit)
				#print ("Connecting door with globalIDs: ", node.globalPathID, " and: ", closeExit)

		
		if (node is EntranceNode):
			var enter: EntranceNode = node as EntranceNode
			var closeEnter: int = AStar.get_closest_point(enter.EnterDoorPath.global_position)
			if (AStar.get_point_position(closeEnter) - enter.EnterDoorPath.global_position).length() <= 0.5:
				AStar.connect_points(node.globalPathID, closeEnter)
				#print ("Connecting door with globalIDs: ", node.globalPathID, " and: ", closeEnter)

# Finds the node with the associated globalID
func findNode(id: int) -> PathingNode:
	for n in MapNodes:
		if n.globalPathID == id:
			return n
	return null



var marker: PackedScene = load("res://WashingMachine(Temp)/Scenes/node_markers.tscn")
var instance: Node
var nod3D: Node3D
var mark: MarkerNode

#func _process(_delta: float) -> void:
	#if Input.is_action_just_pressed("spawnEnemyTest") && !shown:
		#shown = true
		#print ("show markers")
		#markNodes()

func markNodes() -> void:
	for id in AStar.get_point_ids():
		instance = marker.instantiate()
		add_child(instance)
		nod3D = instance as Node3D
		nod3D.position = AStar.get_point_position(id)
		if instance is MarkerNode:
			mark = instance as MarkerNode
			mark.setID(id)

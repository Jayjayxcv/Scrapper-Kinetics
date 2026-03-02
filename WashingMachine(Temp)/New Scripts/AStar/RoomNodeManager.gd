class_name RoomNodeManager extends Node

@export var NodeConnections: Array[NodeAdjacency]

var RoomNodes: Array[PathingNode]
var roomPathID: int = 0

# Adds all children of PathingNode type to RoomNodes array
# Also assigns localPathIDs
func _ready() -> void:
	var ChildNodes: Array[Node] = get_children()
	for n in ChildNodes:
		if (n is PathingNode):
			(n as PathingNode).localPathID = roomPathID
			roomPathID += 1
			RoomNodes.append(n)

# Returns all exit nodes in the room
func getExits() -> Array[ExitNode]:
	
	var exits: Array[ExitNode]
	
	for n in RoomNodes:
		if (n is ExitNode):
			exits.append(n)
	
	return exits

# Returns all entrance nodes in the room
func getEntrances() -> Array[EntranceNode]:
	
	var entrances: Array[EntranceNode]
	
	for n in RoomNodes:
		if (n is EntranceNode):
			entrances.append(n)
	
	return entrances

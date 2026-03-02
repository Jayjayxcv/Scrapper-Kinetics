class_name PathingNode extends Marker3D

@onready var location: Vector3 = self.global_position

@export var connections: Array[PathingNode]

# localPathID is the ID within the room the node is located in
# not sure if this is useful, will delete later if not
var localPathID: int
# globalPathID is the ID within the map as a whole
var globalPathID: int

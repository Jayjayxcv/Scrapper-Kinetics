"""
class_name WashingMachineAI extends CharacterBody3D

@export var pathf: PathFinder

@export var arrivalMargin: float = 1.1
@export var speed: float = 14
@export var fall_acceleration: float = 74

@onready var AStar: AStar3D = AStarManager.AStar

@onready var roamNodes: AStar3D = AStar3D.new()

#signal generatedRooms

var path: PackedVector3Array
var pathID: int = 0

var startID: int
var destinationID: int

var target_velocity: Vector3 = Vector3.ZERO
var distance: Vector3
var direction: Vector3

var start: bool = false

# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	await get_tree().process_frame
	for i in AStar.get_point_ids():
		roamNodes.add_point(i, AStar.get_point_position(i))
	print("ready")
	#start = true


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	#if Input.is_action_just_pressed("jump"):
	#	start = true
	#	print("Start pathing")
	
	#Roams the map via the given path with nodes
	if (start):
		if (pathID < path.size()):
			distance = path[pathID] - transform.origin

			if (distance.length() >= arrivalMargin):
				direction = distance
				if distance != Vector3.ZERO:
					direction = transform.basis * direction.normalized()
			
				target_velocity.x = direction.x * speed
				target_velocity.y = direction.y * speed
				target_velocity.z = direction.z * speed
				
			else:
				#print("Next point")
				nextPathPoint()
		else:
			roamNodes.set_point_disabled(destinationID)
			newRoamPath()
			pathf.findPath(startID, destinationID)
	
	if !is_on_floor():
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
	
	velocity = target_velocity
	
	#Turns the model towards the direction of movement
	var pivot: Node3D = $Model_WashingMachine
	var look: Vector3 = direction - Vector3(0, direction.y, 0)
	if global_position != global_position + look: 
		pivot.look_at(global_position + look, Vector3.UP)
	
	move_and_slide()


func nextPathPoint() -> void:
	pathID = pathID + 1
	
# Finds a new destination for roaming, based off the closest unvisited node (ignoring walls)
func newRoamPath() -> void:
	#print("Finding nearest node path")
	startID = AStar.get_closest_point(transform.origin)
	#print(AStar.get_point_position(startID))
	destinationID = roamNodes.get_closest_point(transform.origin)
	#print(AStar.get_point_position(destinationID))
	
	# If all nodes have been visited, resets the list of visited nodes
	if (destinationID == -1):
		#print("All nodes visited, resetting")
		for n in roamNodes.get_point_count():
			roamNodes.set_point_disabled(n, false)
		destinationID = roamNodes.get_closest_point(transform.origin)
	
	path = AStar.get_point_path(startID, destinationID, true)
	pathID = 0
	#print(path)

func start_pathing() -> void:
	#start = true
	pass

func _on_map_generation_scene_generated() -> void:
	await get_tree().process_frame
	for i in AStar.get_point_ids():
		roamNodes.add_point(i, AStar.get_point_position(i))
	print("ready")
	start = true
	"""

class_name WashingMachineAI extends CharacterBody3D

@export var pathf: PathFinder

@export var arrivalMargin: float = 1.1
@export var speed: float = 14
@export var fall_acceleration: float = 74

@onready var AStar: AStar3D = AStarManager.AStar

@onready var roamNodes: AStar3D = AStar3D.new()

var path: PackedVector3Array = [Vector3.ZERO]
var pathID: int = 0

var roam: bool = false

var startID: int
var destinationID: int

var target_velocity: Vector3 = Vector3.ZERO
var distance: Vector3

var start: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	await get_tree().process_frame
	await get_tree().process_frame
	await get_tree().process_frame
	for i in AStar.get_point_ids():
		roamNodes.add_point(i, AStar.get_point_position(i))
	print("true")
	roam = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	if Input.is_action_just_pressed("jump"):
		start = true
		print("ready")
	
	if (start):
		if (pathID < path.size()):
			#roam = false
			distance = path[pathID] - transform.origin

			if (distance.length() >= arrivalMargin):
				#print(distance.length())
				#print(arrivalMargin)
				#print("traveling")
				#print(distance)
				var direction: Vector3 = distance
				if distance != Vector3.ZERO:
					direction = transform.basis * direction.normalized()
			
			
				target_velocity.x = direction.x * speed
				target_velocity.y = direction.y * speed
				target_velocity.z = direction.z * speed
				var pivot: Node3D = $Model_WashingMachine
				pivot.look_at(global_position + direction, Vector3.UP)
			else:
				print("next point")
				#print(pathID)
				#print(path.size())
				nextPathPoint()
		else:
			roamNodes.set_point_disabled(destinationID)
			newRoamPath()
			pathf.findPath(startID, destinationID)
			#start = false
	

	
	if !is_on_floor():
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
	
	#look_at(transform.origin + target_velocity)
	velocity = target_velocity
	
	#look_at(transform.origin + -velocity, Vector3.UP)
	
	#var look: Vector3 = velocity - Vector3(0, velocity.y, 0)
	
	move_and_slide()


func nextPathPoint() -> void:
	pathID = pathID + 1
	

func newRoamPath() -> void:
	print("finding next path")
	startID = AStar.get_closest_point(transform.origin)
	#print(AStar.get_point_position(startID))
	destinationID = roamNodes.get_closest_point(transform.origin)
	#print(AStar.get_point_position(destinationID))
	if (destinationID == -1):
		for n in roamNodes.get_point_count():
			roamNodes.set_point_disabled(n, false)
		destinationID = roamNodes.get_closest_point(transform.origin)
	path = AStar.get_point_path(startID, destinationID, true)
	pathID = 0
	#print(path)

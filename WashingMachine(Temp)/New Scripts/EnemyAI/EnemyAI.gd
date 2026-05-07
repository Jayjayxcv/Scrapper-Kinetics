## Contains various objects necessary for the enemy's AI

class_name EnemyAI extends CharacterBody3D

@export var pathf: PathFinder

@export var sight: Area3D

@export var attack: Area3D

@export var Animation_Controller: EnemyAnimationController

var start: Vector3
var destination: Vector3

var Path: PackedVector3Array
var pathIndex: int

@onready var AStar: AStar3D = AStarManager.AStar
@onready var roamNodes: AStar3D = AStar3D.new()
@onready var pivot: Node3D = $RotationPivot

@export var arrivalMargin: float = 0.85
@export var speed: float = 8
@export var fall_acceleration: float = 74
@export var rotation_speed: float = 1.0

@export var damage: int = 5
@export var attackIntervalMS: float = 1000
var lastAttack: float = 0


@export var collider: CollisionShape3D

var target_velocity: Vector3 = Vector3.ZERO

var look: Vector3 = Vector3.ZERO

var begin: bool = false

var isSearching: bool = false

var attackTurning: bool = false

func _ready() -> void:
	for i in AStar.get_point_ids():
		roamNodes.add_point(i, AStar.get_point_position(i))
	if (multiplayer.is_server()) :
		#begin = true
		#print("Enemy Spawned")
		pass

func _process(delta: float) -> void:
	if !is_on_floor():
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
	
	velocity = target_velocity
	
	#Turns the model towards the direction of movement
	if (!attackTurning && velocity != Vector3.ZERO):
		#print("No attack")
		look = (velocity - Vector3(0, target_velocity.y, 0))
		if (global_position + look != global_position):
			pivot.look_at(global_position + look, Vector3.UP)
	
	#This does smooth rotations but I can't get it to always point in the right direction
	#I tried abs() then *-1 but that doesnt work either
	#var target_angle: float = atan2(look.x, look.z)
	#pivot.rotation.y = rotate_toward(pivot.rotation.y, target_angle, rotation_speed * delta)
	

	
	move_and_slide()

func spawnReady() -> void:
	pass

"""func _on_map_generation_scene_generated() -> void:
	await get_tree().process_frame
	for i in AStar.get_point_ids():
		roamNodes.add_point(i, AStar.get_point_position(i))
	print("ready")
"""

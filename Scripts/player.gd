class_name Player extends CharacterBody3D

# how fast movment is in meters per second
@export var speed: float = 14
# The downward acceleration when in the air, in meters per second
@export var fall_acceleration: float = 74

@export var mouse_sensitivity: float = 0.002

@export var jump_impulse : float = 12.0

@export var hurtbox : Area3D

@onready var cam_spot: Marker3D = $Pivot/CamSpot
@onready var name_tag: Label3D = $Pivot/NameTag

var target_velocity: Vector3 = Vector3.ZERO

func _enter_tree() -> void:
	set_multiplayer_authority(int(str(name)))

func _ready() -> void:
	
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED
	
func _input(event: InputEvent) -> void:
	
	if $MultiplayerSynchronizer.get_multiplayer_authority() != multiplayer.get_unique_id():
		return
	
	if event is InputEventMouseMotion:
		var event_mouse: InputEventMouseMotion = event as InputEventMouseMotion
		rotate_y(-event_mouse.relative.x * mouse_sensitivity)
		cam_spot.rotate_x(-event_mouse.relative.y * mouse_sensitivity)
		cam_spot.rotation.x = clampf(cam_spot.rotation.x, -deg_to_rad(70), deg_to_rad(70))
		

func _physics_process(delta: float) -> void:
	
	if $MultiplayerSynchronizer.get_multiplayer_authority() != multiplayer.get_unique_id():
		return
	
	#input direction
	var direction: Vector3 = Vector3.ZERO
	
	# We check for each input and update direction accordnly
	if Input.is_action_pressed("move_right"):
		direction.x += 1
	if Input.is_action_pressed("move_left"):
		direction.x -= 1
		
	if Input.is_action_pressed("move_back"):
		direction.z += 1
	if Input.is_action_pressed("move_forward"):
		direction.z -= 1
		
	if direction != Vector3.ZERO:
		direction = transform.basis * direction.normalized()
	
	target_velocity.x = direction.x * speed
	target_velocity.z = direction.z * speed
	
	if !is_on_floor():
		target_velocity.y = target_velocity.y - (fall_acceleration * delta)
		
	if Input.is_action_just_pressed("jump") && is_on_floor():
		target_velocity.y += jump_impulse
	
	velocity = target_velocity
	move_and_slide()
	


func _process(delta: float) -> void:
	if (hurtbox.has_overlapping_areas()):
		print ("Hurt Player")

# this is used just for instensting them 
func get_name_tag() -> Label3D :
	return get_node("Pivot/NameTag")
func get_cam_spot() -> Marker3D :
	return get_node("Pivot/CamSpot")
func get_hand_spot() -> Marker3D :
	return get_node("Pivot/CamSpot/InteractionRaycast/Hand")

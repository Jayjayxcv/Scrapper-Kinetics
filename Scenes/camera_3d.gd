extends Camera3D

@export var acceleration: float = 50.0
@export var moveSpeed: float = 8.0
@export var mouseSpeed: float = 300.0
@export var controllerSpeed: float = 4.5
@export var controllerDeadZone: float = 0.04

var velocity: Vector3 = Vector3.ZERO
var lookAngles: Vector2 = Vector2.ZERO
var controllerLook: Vector2 = Vector2.ZERO

func _process(delta: float) -> void:
	
	if controllerLook.length_squared() > controllerDeadZone:
		lookAngles -= controllerLook * delta * controllerSpeed

	lookAngles.y = clamp(lookAngles.y, -PI / 2, PI / 2)
	rotation = Vector3(lookAngles.y, lookAngles.x, 0)

	var dir: Vector3 = updateDirection()

	if dir != Vector3.ZERO:
		velocity += dir * acceleration * delta
	else:
		velocity = velocity.move_toward(Vector3.ZERO, acceleration * delta)

	velocity = velocity.limit_length(moveSpeed)

	# Move relative to camera orientation
	translate_object_local(velocity * delta)

	if Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)


func updateDirection() -> Vector3:
	var dir: Vector3 = Vector3.ZERO
	
	if Input.is_action_pressed("move_forward"):
		dir += Vector3.FORWARD
	if Input.is_action_pressed("move_backward"):
		dir += Vector3.BACK
	if Input.is_action_pressed("move_left"):
		dir += Vector3.LEFT
	if Input.is_action_pressed("move_right"):
		dir += Vector3.RIGHT
		
	return dir.normalized()


func _input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		lookAngles -= (event as InputEventMouseMotion).relative / mouseSpeed

	if event is InputEventMouseButton:
		Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

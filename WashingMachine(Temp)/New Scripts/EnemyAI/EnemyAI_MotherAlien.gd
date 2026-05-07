class_name MotherAlienAI extends EnemyAI

@export var childSight: Area3D

@export var child: PackedScene

@export var angrySpeedMultipler: int = 2
@export var angerDurationMS: int = 15000

var baseSpeed: int

var angry: bool = false
var lastAnger: float = 0

var instance: ChildAlienAI

func _ready() -> void:
	super()
	
	baseSpeed = speed

func _process(delta: float) -> void:
	super(delta)
	
	if (angry):
		speed = baseSpeed * angrySpeedMultipler
	
	if (angry && Time.get_ticks_msec() - angerDurationMS > lastAnger):
		speed = baseSpeed
		angry = false
		
	instance.motherLocation = global_position
	
	#print("Mother: ", global_position)

func checkChildLost() -> bool:
	return instance.lost

func callChild() -> void:
	instance.called = true

func spawnReady() -> void:
	instance = child.instantiate() as ChildAlienAI
	add_child(instance)
	instance.scale = Vector3(0.5, 0.5, 0.5)
	instance.global_position = global_position + Vector3.UP
	instance.reparent(get_parent())
	instance.motherLocation = global_position
	
	instance.begin = true
	instance.add_to_group("Opp")

class_name ChildAlienAI extends EnemyAI

@export var LostTimerMS: float = 30000

var lost: bool = false

var lastFoundMother: float = 0

var called: bool = false

var motherLocation: Vector3

func _ready() -> void:
	super()
	lastFoundMother = Time.get_ticks_msec()

func _process(delta: float) -> void:
	super(delta)
	#print("Child: ", global_position)

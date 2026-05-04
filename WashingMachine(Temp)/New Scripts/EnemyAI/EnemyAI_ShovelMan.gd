class_name ShovelManAI extends EnemyAI

var home: Node3D

var inventory: Object = null

func _ready() -> void:
	super()

func _process(delta: float) -> void:
	super(delta)

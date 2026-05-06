class_name ShovelManAI extends RoomEnemyAI

@export var ScrapSight : Area3D

@export var ScrapDrop: Node3D

@export var scrap: Node3D

var inventoryCount: int = 0

func _ready() -> void:
	super()

func _process(delta: float) -> void:
	super(delta)

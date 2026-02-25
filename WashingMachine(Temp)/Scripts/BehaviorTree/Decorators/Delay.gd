extends Task

# Ticks the child Task after a timer, repeats if child returns running()

class_name Delay

@export var timer: float = 2.0

func run() -> void:
	await get_tree().create_timer(timer).timeout
	var c: Task = get_child(0) as Task
	c.run()
	running()

func child_running() -> void:
	run()

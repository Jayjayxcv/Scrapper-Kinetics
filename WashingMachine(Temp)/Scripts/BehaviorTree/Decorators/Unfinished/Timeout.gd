extends Task

# Halts the child if it has been running longer than timer

class_name Timeout

@export var timer: float = 2.0

#Gotta figure this one out

"""
func run() -> void:
	await get_tree().create_timer(timer).timeout
	var c: Task = get_child(0) as Task
	c.run()
	running()

func child_running() -> void:
	run()
"""

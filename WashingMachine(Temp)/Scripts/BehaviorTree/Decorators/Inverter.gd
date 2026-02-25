extends Task

# Inverts the report of the child Task

class_name Inverter

func run() -> void:
	var c: Task = get_child(0) as Task
	c.run()
	running()

func child_success() -> void:
	fail()

func child_fail() -> void:
	success()

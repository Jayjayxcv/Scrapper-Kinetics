extends Task

# Reports fail unless one child succeeds

class_name Selector

var current_child: int = 0

func run() -> void:
	var c: Task = get_child(current_child) as Task
	c.run()
	running()

func child_success() -> void:
	current_child = 0
	success()

func child_fail() -> void:
	current_child += 1
	if current_child >= get_child_count():
		current_child = 0
		fail()
	run()

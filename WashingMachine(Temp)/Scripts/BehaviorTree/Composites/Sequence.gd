extends Task

# Reports success unless one child fails

class_name Sequence

var current_child: int = 0

func run() -> void:
	var c: Task = get_child(current_child) as Task
	c.run()
	running()

func child_success() -> void:
	current_child += 1
	if current_child >= get_child_count():
		current_child = 0
		success()
	run()

func child_fail() -> void:
	current_child = 0
	fail()

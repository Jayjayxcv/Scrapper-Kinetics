extends Task

# Repeats the child Task until failure
# Reports running until child fails

class_name RunUntilFail

func run() -> void:
	var c: Task = get_child(0) as Task
	c.run()
	running()

func child_running() -> void:
	var c: Task = get_child(0) as Task
	c.run()

func child_success() -> void:
	var c: Task = get_child(0) as Task
	c.run()

func child_fail() -> void:
	fail()

extends Task

# Reports success unless the child Task reports running()

class_name ForceSuccess

func run() -> void:
	if get_child_count() > 0:
		var c: Task = get_child(0) as Task
		c.run()
		success()

# Ignore child success
func child_success() -> void:
	pass

# Ignore child failure
func child_fail() -> void:
	pass

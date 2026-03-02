extends Task

class_name WashingMachineRoot

func _ready() -> void:
	start()
	run()
	
func run() -> void:
	var c: Task = get_child(0) as Task
	c.run()

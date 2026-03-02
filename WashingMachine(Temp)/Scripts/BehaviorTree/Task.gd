extends Node

class_name Task

# States
enum States{
	FRESH,
	RUNNING,
	FAILED,
	SUCCEEDED,
	CANCELLED
}

var control: Task = null
var tree: Tree = null
var status: States = States.FRESH

# Final methods
func running() -> void:
	print(self.name + " is running")
	status = States.RUNNING
	if control != null:
		control.child_running()

func success() -> void:
	print(self.name + " has succeeded")
	status = States.SUCCEEDED
	if control != null:
		control.child_success()

func fail() -> void:
	print(self.name + " has failed")
	status = States.FAILED
	if control != null:
		control.child_fail()

func cancel() -> void:
	print(self.name + " has cancelled")
	if status == States.RUNNING:
		status = States.CANCELLED
		# Cancel child tasks
		for child in get_children():
			var c: Task = child as Task
			c.cancel()

# Abstract methods
func run() -> void:
	# Process the task and call running(), success(), or fail()
	pass

func child_success() -> void:
	pass

func child_fail() -> void:
	pass

func child_running() -> void:
	pass

# Non-final non-abstact methods
func start() -> void:
	print(self.name + " has started")
	status = States.FRESH
	for child in get_children():
		var c: Task = child as Task
		c.control = self
		c.tree = self.tree
		c.start()


func reset() -> void:
	print(self.name + " has reset")
	cancel()
	status = States.FRESH

extends Task

# Checks a condition, if true, ticks child Task, otherwise reports listed status

class_name Precondition

# Not familiar enough with Godot to figure this one out fast
# Not hard to understand but idk how to have a script method reference atm
# I'll figure it out eventually

"""
@export var condition: Script
@export var reportState: States = States.FAILED

func run() -> void:
	if condition.run():
		var c: Task = get_child(0) as Task
		c.run()
		running()

func child_success() -> void:
	pass

func child_fail() -> void:
	pass
"""

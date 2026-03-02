extends Task

# Runs the child Task once
# something about continuously ticking the child forever if skip is false?
# otherwise skips over "the node" (idk if that means the child or this one)

class_name RunOnce

var skip: bool = true

# Also gotta figure this one out
# ive got a list of decorators pulled up for reference
# i dont really understand this one or how it would be useful ngl
# im just keeping it in case i figure it out so i dont forget

"""
func run() -> void:
	await get_tree().create_timer(timer).timeout
	var c: Task = get_child(0) as Task
	c.run()
	running()

func child_running() -> void:
	run()
"""

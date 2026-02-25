extends Task

# Repeats the child Task (LIMIT) times or until failure
# Reports failure unless all attempts succeed

class_name RepeatUntilFail

# Number of times to run or zero for infinite
@export var LIMIT: int = 5

var count: int = 0
var repeating: bool = false

func run() -> void:
	if not repeating:
		repeating = true
		var c: Task = get_child(0) as Task
		c.run()
	running()

func child_success() -> void:
	if LIMIT > 0:
		count += 1
		if count >= LIMIT:
			count = 0
			repeating = false
			success()
	if repeating:
		var c: Task = get_child(0) as Task
		c.run()

func child_fail() -> void:
	repeating = false
	fail()

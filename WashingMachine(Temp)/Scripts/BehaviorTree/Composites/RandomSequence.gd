extends Task

# Ticks children in random order
# Reports success unless one child fails


class_name RandomSequence

var sequence: Array[int]
var idx: int = 0

func _ready() -> void:
	set_sequence()

func set_sequence() -> void:
	idx = 0
	sequence = range(get_child_count())
	sequence.shuffle()

func run() -> void:
	var c: Task = get_child(sequence[idx]) as Task
	c.run()
	running()

func child_success() -> void:
	idx += 1
	if idx >= sequence.size():
		set_sequence()
		success()

func child_fail() -> void:
	set_sequence()
	fail()

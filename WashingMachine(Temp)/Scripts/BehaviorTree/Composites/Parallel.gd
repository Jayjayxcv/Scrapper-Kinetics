extends Task

# Run all child Tasks together with different success policies
# Reports success if policy condition is met

class_name Parallel

enum Policies{ 
ONESUCCESS, 
ONEFAIL,
ALLSUCCESS,
ALLFAIL,
MORESUCCESS,
MOREFAIL, 
EQUAL
}

@export var policy: Policies = Policies.ONEFAIL

var num_results: int = 0
var num_success: int = 0
var num_fail: int = 0

func run() -> void:
	for child in get_children():
		var c: Task = child as Task
		c.run()
	running()

func child_success() -> void:
	num_results += 1
	match policy:
		Policies.ONESUCCESS:
			set_zero()
			success()
		Policies.ALLFAIL:
			set_zero()
			fail()
	if num_results >= get_child_count():
		finish_results()

func child_fail() -> void:
	num_results += 1
	match policy:
		Policies.ONEFAIL:
			set_zero()
			success()
		Policies.ALLSUCCESS:
			set_zero()
			fail()
	if num_results >= get_child_count():
		finish_results()

func set_zero() -> void:
	num_fail = 0
	num_results = 0
	num_success = 0

func finish_results() -> void:
	match policy:
		Policies.MORESUCCESS:
			var r: bool = num_success > num_fail
			set_zero()
			if r:
				success()
			else:
				fail()
		Policies.MOREFAIL:
			var r: bool = num_fail > num_success
			set_zero()
			if r:
				success()
			else:
				fail()
		Policies.EQUAL:
			var r: bool = num_success == num_fail
			set_zero()
			if r:
				success()
			else:
				fail()
		Policies.ALLSUCCESS:
			set_zero()
			success()
		Policies.ALLFAIL:
			set_zero()
			success()

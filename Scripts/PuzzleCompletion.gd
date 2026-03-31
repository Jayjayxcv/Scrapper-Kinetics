class_name roomComplete extends Node3D
@export var correctSort: bool = false
var plasticSort: bool = false:
	set(plastic_sorted):
		plasticSort = plastic_sorted
		_is_sorting_done()
var electricSort: bool = false:
	set(electric_sorted):
		electricSort = electric_sorted
		_is_sorting_done()
var bioSort: bool = false:
	set(bio_sorted):
		bioSort = bio_sorted
		_is_sorting_done();
@onready var door1: sliding_door = $SlidingDoor
@onready var door2: sliding_door = $SlidingDoor2


# Called every frame. 'delta' is the elapsed time since the previous frame.
#func _process(delta: float) -> void:
	#if plasticSort and electricSort and bioSort:
		#door1.open = true;
		#door2.open = true;

func _is_sorting_done() -> void:
		print("plastic sort = " + str(plasticSort) + " electricSort = " + str(electricSort) + " bio sort = " + str(bioSort));;
		correctSort = plasticSort and electricSort and bioSort;
		print(str(correctSort))
		if(correctSort):
			door1.open = true;
			door2.open = true;

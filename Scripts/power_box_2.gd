extends StaticBody3D
@onready var connect_door: sliding_door = $"../SlidingDoor2"
var powered := false;
	

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_3d_body_entered(body: Node3D) -> void:
		if body.is_in_group("power_cell_global"):
			connect_door.open = true;
			print("powered up")

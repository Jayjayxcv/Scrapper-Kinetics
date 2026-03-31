extends StaticBody3D
@onready var checkRoom: roomComplete = $".."

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_area_3d_body_entered(body: Node3D) -> void:
		if body.is_in_group("Electric Scrap"):
			checkRoom.electricSort = true;
			

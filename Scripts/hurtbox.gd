extends Area3D


func _process(delta: float) -> void:
	if (has_overlapping_areas()):
		print ("Hurt Player")

class_name PlayerHurtbox extends Area3D

@export var health: int = 100

func playerHurt(damage: int) -> void:
	health -= damage
	print("player hurt")



func _on_area_entered(area: Area3D) -> void:
	print("yues")
	if area.is_in_group("projectile") :
		playerHurt(10)

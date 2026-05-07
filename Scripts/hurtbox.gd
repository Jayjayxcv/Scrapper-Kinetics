class_name PlayerHurtbox extends Area3D

@export var health: int = 100

func playerHurt(damage: int) -> void:
	health -= damage
	print("player hurt")

class_name PlayerHurtbox extends Area3D

@export var health: int = 100

func playerHurt(damage: int) -> void:
	health -= damage
	print("player hurt")



func _on_area_entered(area: Area3D) -> void:
	#print("yues")
	if area.is_in_group("projectile") && not GameManager.dead :
		playerHurt(10)
	if health <= 0 && not GameManager.dead:
		_die.rpc()

@rpc("any_peer","call_local")
func _die() -> void:
	$"../InteractionController".queue_free()
	var body: Node3D = $"../Node3D"
	body.hide() 
	GameManager.dead = true

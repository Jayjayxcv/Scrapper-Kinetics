class_name InteractionComponent extends Node

enum InteractionType {
	## boxes bottles scrap any regular item to be picked up
	DEFAULT, 
}

@export var object_ref: Node3D
@export var interaction_type: InteractionType = InteractionType.DEFAULT

@export var throw_power: float = 20

var can_interact: bool = true
var is_interacting: bool = false
var player_hand: Marker3D

func _ready() -> void:
	pass


func pre_interact() -> void:
	#change_authority.rpc(new_authority)
	is_interacting = true
	
	match interaction_type:
		InteractionType.DEFAULT:
			player_hand = GameManager.client_hand
		

func interact() -> void:
	if !can_interact:
		return
	
	match interaction_type:
		InteractionType.DEFAULT:
			_default_interact.rpc(
				object_ref.global_transform.origin,
				player_hand.global_transform.origin)

func aux_interact() -> void:
	match interaction_type:
		InteractionType.DEFAULT:
			_default_throw.rpc(
				-player_hand.global_transform.basis.z.normalized())
			post_interact()

func post_interact() -> void:
	#change_authority.rpc(1)
	is_interacting = false

@rpc("any_peer","call_local")
func _default_interact(object_current_position: Vector3, player_hand_position: Vector3) -> void:
	
	var object_distance:Vector3 = player_hand_position-object_current_position
	
	var rigid_body_3d: RigidBody3D = object_ref as RigidBody3D
	if rigid_body_3d:
		rigid_body_3d.set_linear_velocity((object_distance)*(5/rigid_body_3d.mass))

@rpc("any_peer","call_local")
func _default_throw(throw_direction: Vector3) -> void:
	#var object_distance:Vector3 = player_hand_position-object_current_position
	
	var rigid_body_3d: RigidBody3D = object_ref as RigidBody3D
	if rigid_body_3d:
		var throw_strength : float = throw_power/rigid_body_3d.mass
		rigid_body_3d.set_linear_velocity(throw_direction * throw_strength)
		
		can_interact = false
		await  get_tree().create_timer(2.0).timeout
		can_interact = true

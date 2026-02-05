extends Node

@onready var interaction_raycast: RayCast3D = $"../Pivot/CamSpot/InteractionRaycast"
@onready var player_camera: Camera3D = $"../../../Maincam"

var current_object: Object
var last_potential_object: Object

var interaction_component: InteractionComponent

func _physics_process(_delta: float) -> void:
	if $"../MultiplayerSynchronizer".get_multiplayer_authority() != multiplayer.get_unique_id():
		return
	
	# if we were interacting continue to interact
	if current_object:
		if Input.is_action_just_pressed("secondary_interact") && interaction_component:
			interaction_component.aux_interact()
		elif Input.is_action_pressed("primary_interact") && interaction_component:
			interaction_component.interact()
			
		elif interaction_component:
			interaction_component.post_interact()
			current_object = null
		
	else :
		var potential_object: Node = interaction_raycast.get_collider()
		
		if Input.is_action_pressed("primary_interact") :
			if potential_object and potential_object is Node:
				interaction_component = potential_object.get_node_or_null("InteractionComponent")
				if interaction_component :
					if !interaction_component.can_interact:
						return
					
					last_potential_object = current_object
				
				
					current_object = potential_object
					interaction_component.pre_interact()

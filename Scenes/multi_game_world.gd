extends Node3D
class_name World


@export var player_scene: PackedScene
@export var player_vr_scene: PackedScene
@export var player_spawner: MultiplayerSpawner

@export var main_cam: PhantomCamera3D

func _ready() -> void:
	player_spawner.spawn_function = _ms_player

func spawn_player(authority_pid: int) -> void:
	player_spawner.spawn(authority_pid)

func _ms_player(authority_pid: int) -> Node3D:
	
	
	if authority_pid == 1:
		var player: Node3D = player_vr_scene.instantiate()
		player.add_to_group("Player")
		var spawn: Marker3D = $SpawnLocations/Marker3D
		player.position = spawn.position
		player.name = str(authority_pid)
		
		return player
		
	else :
		var player: Player = player_scene.instantiate()
		player.add_to_group("Player")
		var spawn: Marker3D = $SpawnLocations/Marker3D2
		player.position = spawn.position
		
		if authority_pid == multiplayer.get_unique_id():
			main_cam.follow_target = player.get_cam_spot()
			main_cam.look_at_target = player.get_cam_spot()
		
			GameManager.client_hand = player.get_hand_spot()
	
		player.name = str(authority_pid)
	
		return player

func spawn_rooms(new_seed: int) -> void:
	print("spawning rooms")
	var map_generation_manager: MapGeneratorManager = $MapGenerationScene as MapGeneratorManager
	map_generation_manager.generate_map(new_seed)

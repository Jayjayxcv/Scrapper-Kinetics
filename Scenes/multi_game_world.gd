extends Node3D
class_name World


@export var player_scene: PackedScene
@export var player_spawner: MultiplayerSpawner

@export var enemy_scene: PackedScene

@export var main_cam: PhantomCamera3D

func _ready() -> void:
	player_spawner.spawn_function = _ms_player

func spawn_player(authority_pid: int) -> void:
	player_spawner.spawn(authority_pid)

func _ms_player(authority_pid: int) -> Player:
	var player: Player = player_scene.instantiate()
	player.add_to_group("Player")
	if authority_pid == 1:
		var spawn: Marker3D = $SpawnLocations/Marker3D
		player.position = spawn.position
	else :
		var spawn: Marker3D = $SpawnLocations/Marker3D2
		player.position = spawn.position
	
	if authority_pid == multiplayer.get_unique_id():
		main_cam.follow_target = player.get_cam_spot()
		main_cam.look_at_target = player.get_cam_spot()
		
		GameManager.client_hand = player.get_hand_spot()
	
	player.name = str(authority_pid)
	
	return player

func spawn_rooms(new_seed: int) -> void:
	var map_generation_manager: MapGeneratorManager = $MapGenerationScene as MapGeneratorManager
	map_generation_manager.generate_map(new_seed)
	var washing_machine: WashingMachineAI = $Enemy_WashingMachine
	washing_machine.pathf = $PathFinder
	washing_machine.start_pathing()

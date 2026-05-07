extends Node3D
class_name World


@export var player_scene: PackedScene
@export var player_vr_scene: PackedScene
@export var player_spawner: MultiplayerSpawner

@export var enemy_scene: PackedScene

@export var main_cam: PhantomCamera3D

@export var spawns: Array[Marker3D]
var player_spawn_num: int = 0

func _ready() -> void:
	player_spawner.spawn_function = _ms_player

func spawn_player(authority_pid: int, playerinfo: Array) -> void:
		player_spawner.spawn([authority_pid, playerinfo[0], playerinfo[1]])

# data wants (authority_pid and is_vr)
func _ms_player(data: Array) -> Node3D:
	print(data)
	var authority_pid: int = data[0]
	var lable_name: String = data[1]
	var is_vr: bool = data[2]
	
	var spawn: Marker3D = spawns[player_spawn_num % spawns.size()]
	
	if is_vr:
		var player: Node3D = player_vr_scene.instantiate()
		player.add_to_group("Player")
		player.position = spawn.position
		player.name = str(authority_pid)

		var nameTag: Label3D = player.find_child("NameTag")
		nameTag.text = lable_name
		
		if authority_pid == multiplayer.get_unique_id():
			var modle: MeshInstance3D = player.find_child("Mesh")
			modle.hide()
		
		
		player_spawn_num += 1
		
		return player
		
	else :
		var player: Character = player_scene.instantiate()
		player.add_to_group("Player")
		player.position = spawn.position
		
		if authority_pid == multiplayer.get_unique_id():
			#main_cam.follow_target = player.get_cam_spot()
			#main_cam.look_at_target = player.get_cam_spot()
			GameManager.client_hand = player.get_hand_spot()
			player.get_cam().priority = 2
			var modle: MeshInstance3D = player.find_child("Mesh")
			modle.hide()
		
		player.name = str(authority_pid)
		
		var nameTag: Label3D = player.find_child("NameTag")
		nameTag.text = lable_name
		
		player_spawn_num += 1
		
		return player

func spawn_rooms(new_seed: int) -> void:
	var map_generation_manager: MapGeneratorManager = $MapGenerationScene as MapGeneratorManager
	map_generation_manager.generate_map(new_seed)
	GameManager.rooms_generated.emit()
	#var washing_machine: WashingMachineAI = $Enemy_WashingMachine
	#washing_machine.pathf = $PathFinder
	#washing_machine.start_pathing()

func respawn_rooms(new_seed: int) -> void:
	var map_generation_manager: MapGeneratorManager = $MapGenerationScene as MapGeneratorManager
	var quest_tracker: QuestTracker = $Quest
	quest_tracker._deinitialize_scoreing()
	map_generation_manager.regenerate_map(new_seed)
	GameManager.rooms_generated.emit()

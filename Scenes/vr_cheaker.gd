extends Node

@export var is_vr : bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if is_vr:
		GameManager.is_vr = true
		GameManager.client_player_info[1] = true
	
	
	var args: Array = Array(OS.get_cmdline_args())
	
	if !is_vr and args.has("--xr-mode on"):
		get_tree().change_scene_to_file("res://Scenes/Entities/game_and_ui_vr.tscn")

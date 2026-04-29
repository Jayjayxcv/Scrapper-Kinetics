extends CanvasLayer

@onready var lobby: Control = $Lobby
@onready var connection_manager: Control = $ConnectionManager


func _ready() -> void:
	GameManager.game_started.connect(_on_lobby_started_game)
	GameManager.quit_game.connect(_on_lobby_quit_game)

func _on_connection_manager_hosting() -> void:
	_switch_to_lobby()


func _on_connection_manager_joining() -> void:
	_switch_to_lobby()

func _switch_to_lobby() -> void:
	connection_manager.hide()
	lobby.show()

func _on_lobby_started_game() -> void:
	_hide_child.rpc("Lobby")


@rpc("call_local")
func _hide_child(path: NodePath) -> void:
	var child: Control = get_node(path)
	child.hide()


func _on_lobby_quit_game() -> void:
	lobby.hide()
	connection_manager.show()

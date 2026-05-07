extends Label

@export var player : PlayerHurtbox

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if $"../../MultiplayerSynchronizer".get_multiplayer_authority() == multiplayer.get_unique_id():
		show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	text = "Health: " + str(player.health)

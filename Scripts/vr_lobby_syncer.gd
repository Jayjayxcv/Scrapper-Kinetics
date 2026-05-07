extends Node

func _ready() -> void:
	var card_holder: HBoxContainer = $"../Screen/Ui/Lobby/Centered/PlayerCards"
	card_holder.child_entered_tree.connect(_on_card_child_entered_tree)

func _on_card_child_entered_tree(node: Node) -> void:
	if node is MultiplayerSpawner:
		return
	
	var normalPlayerCard: PlayerCard = node
	var vrPlayerCards: HBoxContainer = $"../Screen/Ui/Lobby/Centered/PlayerCards"
	var vrPlayerCard: PlayerCard  = normalPlayerCard.duplicate()
	
	normalPlayerCard.name_changed.connect(vrPlayerCard.update_lable)
	
	vrPlayerCards.add_child(vrPlayerCard)

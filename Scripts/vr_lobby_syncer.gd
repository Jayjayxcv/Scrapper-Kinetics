extends Node


func _on_ui_child_entered_tree(node: Node) -> void:
	var normalPlayerCard: PlayerCard = node
	var vrPlayerCards: HBoxContainer = $"../Screen/Ui/Lobby/Centered/PlayerCards"
	var vrPlayerCard: PlayerCard  = normalPlayerCard.duplicate()
	
	normalPlayerCard.name_changed.connect(vrPlayerCard.update_lable)
	
	vrPlayerCards.add_child(vrPlayerCard)

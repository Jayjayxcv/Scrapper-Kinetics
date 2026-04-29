extends PanelContainer


func _on_line_edit_text_changed(new_text: String) -> void:
	GameManager.client_player_info[0] = new_text

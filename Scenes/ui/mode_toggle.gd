extends Button



func _on_toggled(toggled_on: bool) -> void:
	if toggled_on: 
		text = "Connection Mode : Enet"
	else:
		text = "Connection Mode : Relay"

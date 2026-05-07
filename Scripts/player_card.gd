extends VBoxContainer
class_name PlayerCard

signal name_changed(new_name: String)

var old_name: String

func _ready() -> void:
	var current_name: Label = $Label
	old_name = current_name.text

func update_lable(new_name: String) -> void:
	var current_name: Label = $Label
	current_name.text = new_name


func _on_multiplayer_synchronizer_synchronized() -> void:
	var current_name: Label = $Label
	if current_name.text != old_name:
		name_changed.emit(current_name.text)
		old_name = current_name.text

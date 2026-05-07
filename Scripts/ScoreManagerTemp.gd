# quest_tracker.gd
class_name quest_tracker extends Area3D

@export var quest_text_find: String = "Find the scrap"
@export var quest_text_collect: String = "Collect the scrap"
@export var quest_text_complete: String = "Quest completed"
@export var scrap: Node3D

signal state_changed

enum QuestState { FIND, COLLECT, COMPLETE }
var state: QuestState = QuestState.FIND

var start_zone: Area3D = null
var player_inside: bool = false

func _ready() -> void:
	add_to_group("task")

	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

	start_zone = _find_start_zone()
	if start_zone:
		start_zone.body_entered.connect(_on_start_zone_body_entered)

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Player"):
		player_inside = true
		print("Player enters region")
		if state == QuestState.FIND:
			print("Player finding region recognized")
			state = QuestState.COLLECT
			state_changed.emit()

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group("Player"):
		player_inside = false

func _on_start_zone_body_entered(body: Node3D) -> void:
	if state == QuestState.COLLECT and body == scrap:
		print("Scrap collection recognized")
		state = QuestState.COMPLETE
		state_changed.emit()

func _find_start_zone() -> Area3D:
	var nodes: Array[Node] = get_tree().get_nodes_in_group("Start")
	if nodes.size() > 0 and nodes[0] is Area3D:
		return nodes[0] as Area3D
	push_warning("No Area3D found in group 'Start'")
	return null

func get_quest_text() -> String:
	match state:
		QuestState.FIND:
			return quest_text_find
		QuestState.COLLECT:
			return quest_text_collect
		QuestState.COMPLETE:
			GameManager.quest_done = true
			return quest_text_complete
	return ""



#extends Area3D
#
## The name of the group we assigned to our target objects
#const TARGET_GROUP = "Scrap"
#
#var total_objects_in_scene: int = 0
#var objects_in_zone: int = 0
#
#func _ready() -> void:
	#var all_targets: Array[Node] = get_tree().get_nodes_in_group(TARGET_GROUP)
	#total_objects_in_scene = all_targets.size()
	#
	#body_entered.connect(_on_body_entered)
	#body_exited.connect(_on_body_exited)
	#
	#get_tree().node_added.connect(_on_node_added)
	#get_tree().node_removed.connect(_on_node_removed)
	#
	#_update_display()
#
#func _on_body_entered(body: Node3D) -> void:
	#if body.is_in_group(TARGET_GROUP):
		#objects_in_zone += 1
		#_update_display()
#
#func _on_body_exited(body: Node3D) -> void:
	#if body.is_in_group(TARGET_GROUP):
		#objects_in_zone -= 1
		#_update_display()
#
#func _on_node_added(node: Node) -> void:
	#if node.is_in_group(TARGET_GROUP):
		#total_objects_in_scene += 1
		#_update_display()
#
#func _on_node_removed(node: Node) -> void:
	#if node.is_in_group(TARGET_GROUP):
		#total_objects_in_scene -= 1
		#_update_display()
#
#func _update_display() -> void:
	#var output_text: String = str(objects_in_zone) + "/" + str(total_objects_in_scene) + " collected"
	#print(output_text)
	#
	#if objects_in_zone == total_objects_in_scene and total_objects_in_scene > 0:
		#print("Success! All scrap have been collected!")

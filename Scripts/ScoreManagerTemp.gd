class_name ScoreManager extends Area3D

@export var quest_name: String = "Scrap Collection Task"
@export var scrap_nodes: Array[NodePath] = []

enum QuestState { FIND, COLLECT, COMPLETE }

var state: QuestState = QuestState.FIND
var tracked_scraps: Array[Node3D] = []
var start_zone: Area3D = null

static var all_trackers: Array = [] # should hold all active quest trackers

func _ready() -> void:
	all_trackers.append(self)

	for path in scrap_nodes:
		var node: Node = get_node_or_null(path)
		if node:
			tracked_scraps.append(node)

	# Find the start zone somewhere in the scene
	start_zone = _find_start_zone()
	if start_zone:
		start_zone.body_entered.connect(_on_start_zone_body_entered)

	# Listen for scrap entering *this* area (the pickup zone)
	body_entered.connect(_on_body_entered)

	_update_display()

func _exit_tree() -> void:
	all_trackers.erase(self)

# --- Signal handlers ---

func _on_body_entered(body: Node3D) -> void:
	if state != QuestState.FIND:
		return
	if body in tracked_scraps:
		state = QuestState.COLLECT
		_update_display()

func _on_start_zone_body_entered(body: Node3D) -> void:
	if state != QuestState.COLLECT:
		return
	if body in tracked_scraps:
		state = QuestState.COMPLETE
		_update_display()

# --- Helpers ---

func _find_start_zone() -> Area3D:
	var nodes: Array[Node] = get_tree().get_nodes_in_group("Start")
	if nodes.size() > 0 and nodes[0] is Area3D:
		return nodes[0] as Area3D
	push_warning(quest_name + ": No Area3D found in group 'Start'")
	return null

func get_quest_text() -> String:
	match state:
		QuestState.FIND:
			return quest_name + ": Find the scrap"
		QuestState.COLLECT:
			return quest_name + ": Collect the scrap"
		QuestState.COMPLETE:
			return quest_name + ": Complete"
	return ""

func is_complete() -> bool:
	return state == QuestState.COMPLETE

func _update_display() -> void:
	print(get_quest_text())

# --- Static API for the player / UI to use ---

static func get_all_quest_summaries() -> Array[String]:
	var summaries: Array[String] = []
	for tracker: ScoreManager in all_trackers:
		if is_instance_valid(tracker):
			summaries.append(tracker.get_quest_text())
	return summaries

static func are_all_complete() -> bool:
	for tracker: ScoreManager in all_trackers:
		if is_instance_valid(tracker) and not tracker.is_complete():
			return false
	return true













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

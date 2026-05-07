extends Label3D

class_name QuestTracker

@export var quest_order: Array[String] = [
	"Find the scrap",
	"Collect the scrap",
	"Quest completed",
]

@export var label: Label3D

#func _ready() -> void:
	#var timer := Timer.new()
	#timer.wait_time = 0.25
	#timer.autostart = true
	#timer.timeout.connect(_refresh)
	#add_child(timer)
	#_refresh()
	
#func _ready() -> void:
	#for tracker: quest_tracker in get_tree().get_nodes_in_group("task"):
		#tracker.state_changed.connect(_refresh)
#
	#get_tree().node_added.connect(_on_node_added)
#
	#_refresh()
	
func _ready() -> void:
	GameManager.rooms_generated.connect(_initialize_scoreing)
	
func _initialize_scoreing() -> void:
	show()
	for tracker: quest_tracker in get_tree().get_nodes_in_group("task"):
		tracker.state_changed.connect(_refresh)

	get_tree().node_added.connect(_on_node_added)

	_refresh()

func _deinitialize_scoreing() -> void:
	for tracker: quest_tracker in get_tree().get_nodes_in_group("task"):
		tracker.state_changed.disconnect(_refresh)
	get_tree().node_added.disconnect(_on_node_added)
	hide()

func _on_node_added(node: Node) -> void:
	await get_tree().process_frame
	if node.is_in_group("task") and node.has_signal("state_changed"):
		var qt: quest_tracker = node
		qt.state_changed.connect(_refresh)
		_refresh()

func _refresh() -> void:
	var trackers: Array[Node] = get_tree().get_nodes_in_group("task")
	
	if trackers.size() == 0:
		GameManager.quest_done = true

	var counts: Dictionary = {}
	for tracker: quest_tracker in trackers:
		if tracker.has_method("get_quest_text"):
			var text: String = tracker.get_quest_text()
			if counts.has(text):
				counts[text] += 1
			else:
				counts[text] = 1

	var lines: Array[String] = []
	var shown: Dictionary = {}

	for quest_text in quest_order:
		if counts.has(quest_text):
			var count: int = counts[quest_text]
			if count > 1:
				lines.append(quest_text + " x" + str(count))
			else:
				lines.append(quest_text)
			shown[quest_text] = true

	for quest_text: String in counts.keys():
		if not shown.has(quest_text):
			var count: int = counts[quest_text]
			if count > 1:
				lines.append(quest_text + " x" + str(count))
			else:
				lines.append(quest_text)
				
	#print("\n".join(lines))
	label.text = "\n".join(lines)

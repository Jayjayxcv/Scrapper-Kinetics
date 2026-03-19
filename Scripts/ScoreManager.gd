extends Area3D

# The name of the group we assigned to our target objects
const TARGET_GROUP = "Scrap"

var total_objects_in_scene: int = 0
var objects_in_zone: int = 0

func _ready() -> void:
	var all_targets: Array[Node] = get_tree().get_nodes_in_group(TARGET_GROUP)
	total_objects_in_scene = all_targets.size()
	
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)
	
	get_tree().node_added.connect(_on_node_added)
	get_tree().node_removed.connect(_on_node_removed)
	
	_update_display()

func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group(TARGET_GROUP):
		objects_in_zone += 1
		_update_display()

func _on_body_exited(body: Node3D) -> void:
	if body.is_in_group(TARGET_GROUP):
		objects_in_zone -= 1
		_update_display()

func _on_node_added(node: Node) -> void:
	if node.is_in_group(TARGET_GROUP):
		total_objects_in_scene += 1
		_update_display()

func _on_node_removed(node: Node) -> void:
	if node.is_in_group(TARGET_GROUP):
		total_objects_in_scene -= 1
		_update_display()

func _update_display() -> void:
	var output_text: String = str(objects_in_zone) + "/" + str(total_objects_in_scene) + " collected"
	print(output_text)
	
	if objects_in_zone == total_objects_in_scene and total_objects_in_scene > 0:
		print("Success! All scrap have been collected!")

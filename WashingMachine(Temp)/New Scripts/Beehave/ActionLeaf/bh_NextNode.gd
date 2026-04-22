##Moves the body to the next node in the Node Path, returns [code]SUCCESS[/code] once finished
##Returns [code]FAILURE[/code] if failed

class_name MoveToNextPathNode extends EnemyAI_ActionLeaf

@export var stats: EnemyAI


func tick(actor: Node, blackboard: Blackboard) -> int:
	#print("NextNode Ticked")

	var distance: Vector3 = stats.Path[stats.pathIndex] - stats.transform.origin
	#print("Distance: ", distance.length())
	#print ("Origin: ", stats.transform.origin)
	if (distance.length() >= stats.arrivalMargin):
		var direction: Vector3 = Vector3.ZERO
		if distance != Vector3.ZERO:
			#print("Normal: ", direction.normalized())
			direction = stats.transform.basis * distance.normalized()
			#print("Basis: ", stats.transform.basis)
			#print("Direction: ", direction)
		stats.target_velocity.x = direction.x * stats.speed
		stats.target_velocity.y = direction.y * stats.speed
		stats.target_velocity.z = direction.z * stats.speed
		
		#print ("Target Velocity: ", stats.target_velocity)
	else:
		#print(distance.length())
		#print("Next point")
		stats.pathIndex += 1
		#print("Index: ", stats.pathIndex)
		return SUCCESS
	return RUNNING

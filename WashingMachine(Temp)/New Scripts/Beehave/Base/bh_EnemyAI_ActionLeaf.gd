##Base Class for other [code]Action Leaves[/code] dedicated to [code]EnemyAI[/code]. 
## Mostly for organization puposes

class_name EnemyAI_ActionLeaf extends ActionLeaf


func tick(actor: Node, blackboard: Blackboard) -> int:
	return SUCCESS

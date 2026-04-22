##Base Class for other [code]Condition Leaves[/code] dedicated to [code]EnemyAI[/code]. 
## Mostly for organization puposes

class_name EnemyAI_ConditionLeaf extends ConditionLeaf


func tick(actor: Node, blackboard: Blackboard) -> int:
	return SUCCESS

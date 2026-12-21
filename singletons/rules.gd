extends Node

enum Action
{
	move_left,
	move_right,
	move_up,
	move_down,
	fireball,
	lightning,
	smite,
	wait
}

class ActionInstance:
	var type: Action
	var target: Vector2i

class Rule:
	var follows: Callable
	var description: String

var prev_actions: Array[ActionInstance]
var all_possible_rules: Array[Rule]
var active_rules: Array[Rule]

func follows_all_active_rules(action: ActionInstance) -> bool:
	for rule in active_rules:
		if(!rule.follows.call(action)):
			return false
			
	return true

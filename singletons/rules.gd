extends Node

enum Action
{
	move,
	fireball,
	lightning,
	smite,
	wait
}

enum RuleType{
	no_move_left
}

const _up:    Vector2i = Vector2i( 0,  1)
const _down:  Vector2i = Vector2i( 0, -1)
const _left:  Vector2i = Vector2i(-1,  0)
const _right: Vector2i = Vector2i( 1,  0)

class ActionInstance:
	var type: Action
	var target: Vector2i

class Rule:
	var follows: Callable
	var description: String

var prev_actions: Array[ActionInstance]
var all_possible_rules: Array[Rule]
var active_rules: Array[RuleType]

func follows_all_active_rules(action: ActionInstance) -> bool:
	for rule in active_rules:
		if(!all_possible_rules[rule].follows.call(action)):
			return false

	return true
	
func _ready() -> void:
	var rule = Rule.new()
	rule.follows = _no_move_left
	rule.description = "Prevents the player from moving left"
	
	all_possible_rules.append(rule)
	active_rules.append(RuleType.no_move_left)

func _no_move_left(action: ActionInstance) -> bool:
	if action.type != Action.move:
		return true
	
	return action.target != _left

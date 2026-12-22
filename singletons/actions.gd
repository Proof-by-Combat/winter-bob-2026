extends Node

const up:    Vector2i = Vector2i( 0,  1)
const down:  Vector2i = Vector2i( 0, -1)
const left:  Vector2i = Vector2i(-1,  0)
const right: Vector2i = Vector2i( 1,  0)

enum Action
{
	move,
	fireball,
	lightning,
	smite,
	wait
}

class ActionInstance:
	var type: Action
	var target: Vector2i
	var start: Callable
	var step: Callable
	var is_done: Callable

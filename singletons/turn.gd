extends Node

var turn_havers: Array

var _current_turn: int = 0
var _turn_change: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if _turn_change:
		turn_havers[_current_turn].start()
		_turn_change = false
	
	turn_havers[_current_turn].step()
	
	if !turn_havers[_current_turn].is_alive():
		turn_havers.remove_at(_current_turn)
		_current_turn %= turn_havers.size()
		_turn_change = true
	elif turn_havers[_current_turn].is_done():
		_current_turn = (_current_turn + 1) % turn_havers.size()
		_turn_change = true

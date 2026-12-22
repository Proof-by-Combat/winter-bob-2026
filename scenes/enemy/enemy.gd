extends Node2D

class_name Enemy

var _finished: bool = false
var _alive: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func is_done() -> bool:
	return _finished

func is_alive() -> bool:
	return _alive
	
func start():
	_finished = false

func step():
	_finished = true

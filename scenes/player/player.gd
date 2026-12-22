extends Node2D

class_name Player

@export var collision_grid: TileMapLayer
@onready var ui = $"../Ui"

var grid_position: Vector2i = Vector2i(5,5)
var target_position: Vector2

const _up:    Vector2i = Vector2i( 0,  1)
const _down:  Vector2i = Vector2i( 0, -1)
const _left:  Vector2i = Vector2i(-1,  0)
const _right: Vector2i = Vector2i( 1,  0)

var _action: Actions.ActionInstance
var _player_state: STATE

enum STATE {
	input_waiting,
	input_validating,
	start_action,
	doing_action,
	done
} 
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(collision_grid != null, "Player is missing TileMapLayer Reference. Set this via export in Player.")
	target_position = position
	Turn.turn_havers.append(self)
	position = collision_grid.map_to_local(grid_position)

func _input(event: InputEvent) -> void:
	if !_player_state == STATE.input_waiting:
		return
	
	if event.is_action_pressed("mouse_left"):
		print("Clicked at ", collision_grid.local_to_map(event.position))
		var grid_cord: Vector2i = collision_grid.local_to_map(event.position)
		var data = collision_grid.get_cell_tile_data(grid_cord)
		if data:
			pass
		else:
			if (ui.awaiting == ui.Action.MOVE):
				_action.type = Actions.Action.move
				_action.target = grid_cord - grid_position
				_action.is_done = _done_moving
				_action.step = _continue_move
				_action.start = _start_move
				_player_state = STATE.input_validating


func _is_valid_move(target: Vector2i):
	return target == _up or target == _down or target == _left or target == _right



func _is_valid_action() -> bool:
	match _action.type:
		Actions.Action.move:
			if !_is_valid_move(_action.target):
				return false
		_:
			return false
	
	
	if(!Rules.follows_all_active_rules(_action)):
		print("That action breaks the Rules")
		return false
		
	return true

func _preform_action():
	match _action.type:
		Rules.Action.move:
			_start_move()
	
	Rules.prev_actions.append(_action)

func _start_move():
	print(_action.target)
	grid_position += _action.target
	target_position = collision_grid.map_to_local(grid_position)

func _continue_move():
	position = position.lerp(target_position, .1)

func _done_moving() -> bool:
	return position.is_equal_approx(target_position)

func start():
	_action = Actions.ActionInstance.new()
	_player_state = STATE.input_waiting

func step():
	if _player_state == STATE.input_validating:
		if _is_valid_action():
			ui.start_wait()
			_action.start.call()
			_player_state = STATE.doing_action
		else:
			_player_state = STATE.input_waiting
	
	if _player_state == STATE.doing_action:
		_action.step.call()
		if _action.is_done.call():
			_player_state = STATE.done
			ui.start_selection()
			print("Turn Over")


func is_done():
	return _player_state == STATE.done

func is_alive():
	return true

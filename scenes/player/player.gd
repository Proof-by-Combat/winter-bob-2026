extends Node2D

@export var collision_grid: TileMapLayer
var grid_position: Vector2i = Vector2i.ZERO
var target_position: Vector2


const _up:    Vector2i = Vector2i( 0,  1)
const _down:  Vector2i = Vector2i( 0, -1)
const _left:  Vector2i = Vector2i(-1,  0)
const _right: Vector2i = Vector2i( 1,  0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	assert(collision_grid != null, "Player is missing TileMapLayer Reference. Set this via export in Player.")
	target_position = position

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = position.lerp(target_position, .1)

func _input(event: InputEvent) -> void:
	var action = Rules.ActionInstance.new()
	if event.is_action_pressed("mouse_left"):
		print("Clicked at ", collision_grid.local_to_map(event.position))
		var grid_cord: Vector2i = collision_grid.local_to_map(event.position)
		var data = collision_grid.get_cell_tile_data(grid_cord)
		if data:
			pass
		else:
			if(_is_valid_move(grid_cord)):
				action.type = Rules.Action.move
				action.target = grid_cord - grid_position
				_preform_action(action)


func _is_valid_move(target: Vector2i):
	var offset: Vector2i = grid_position - target
	return offset == _up or offset == _down or offset == _left or offset == _right

func _move(target: Vector2i):
	grid_position += target
	target_position = collision_grid.map_to_local(grid_position)



func _preform_action(action: Rules.ActionInstance):
	if(!Rules.follows_all_active_rules(action)):
		print("That action breaks the Rules")
		return
	
	match action.type:
		Rules.Action.move:
			_move(action.target)
	
	Rules.prev_actions.append(action)

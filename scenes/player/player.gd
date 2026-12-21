extends Node2D

@export var collision_grid: TileMapLayer
var grid_position: Vector2i = Vector2i.ZERO


var _up:    Vector2i = Vector2i( 0,  1)
var _down:  Vector2i = Vector2i( 0, -1)
var _left:  Vector2i = Vector2i(-1,  0)
var _right: Vector2i = Vector2i( 1,  0)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collision_grid.collision_visibility_mode = TileMapLayer.DEBUG_VISIBILITY_MODE_FORCE_SHOW
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
		
	pass

func _input(event: InputEvent) -> void:
	var action: Rules.ActionInstance = Rules.ActionInstance()
	if event.is_action_pressed("mouse_left"):
		print("Clicked at ", collision_grid.local_to_map(event.position))
		var grid_cord: Vector2i = collision_grid.local_to_map(event.position)
		var data = collision_grid.get_cell_tile_data(grid_cord)
		if data:
			pass
		else:
			if(_is_valid_move(grid_cord)):
				action.type = Rules.move_up
				action.target = grid_cord
				if(Rules.follows_all_active_rules(action)):			
					_move(grid_cord)
	
		

func _is_valid_move(target: Vector2i):
	var offset: Vector2i = grid_position - target
	return offset == _up or offset == _down or offset == _left or offset == _right

func _move(target: Vector2i):
	grid_position = target
	position = collision_grid.map_to_local(grid_position)

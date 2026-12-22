extends TileMapLayer

enum TileType {
	WALL,
	YELLOW,
	GREEN,
	BLUE,
	ORANGE,
	MAGENTA,
	LIGHT_BLUE,
	PURPLE
}

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func get_tile_type(pos : Vector2i) -> TileType:
	return get_cell_atlas_coords(pos).x as TileType
	

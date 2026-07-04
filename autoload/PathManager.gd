extends Node

class_name PathManager

@onready var astar: AStarGrid2D = AStarGrid2D.new()

var map_size: Vector2i = Vector2i(20, 15)
var tile_size: Vector2 = Vector2(32, 32)
var entrance: Vector2i = Vector2i.ZERO
var exit: Vector2i = Vector2i.ZERO
var current_path: Array[Vector2i] = []
var blocked_positions: Array[Vector2i] = []

signal path_updated(new_path: Array[Vector2i])
signal path_blocked()

func _ready():
	setup_astar()

func setup_astar():
	astar.region = Rect2i(Vector2i.ZERO, map_size)
	astar.cell_size = tile_size
	astar.diagonal_mode = AStarGrid2D.DiagonalMode.ALWAYS

func set_map_size(width: int, height: int):
	map_size = Vector2i(width, height)
	setup_astar()

func set_tile_size(size: Vector2):
	tile_size = size
	setup_astar()

func set_entrance(pos: Vector2i):
	entrance = pos
	calculate_path()

func set_exit(pos: Vector2i):
	exit = pos
	calculate_path()

func add_blocked_position(pos: Vector2i):
	if not blocked_positions.has(pos):
		blocked_positions.append(pos)
		if pos != entrance and pos != exit:
			astar.set_point_solid(pos, true)
		calculate_path()

func remove_blocked_position(pos: Vector2i):
	if blocked_positions.has(pos):
		blocked_positions.erase(pos)
		astar.set_point_solid(pos, false)
		calculate_path()

func is_position_blocked(pos: Vector2i) -> bool:
	return blocked_positions.has(pos)

func calculate_path() -> bool:
	if entrance == Vector2i.ZERO or exit == Vector2i.ZERO:
		return false

	current_path = astar.get_id_path(entrance, exit)
	
	if current_path.is_empty():
		emit_signal("path_blocked")
		return false
	
	emit_signal("path_updated", current_path)
	return true

func get_world_path() -> Array[Vector2]:
	var world_path: Array[Vector2] = []
	for pos in current_path:
		world_path.append(pos * tile_size + tile_size / 2)
	return world_path

func get_path_length() -> int:
	return current_path.size()

func is_path_valid() -> bool:
	return not current_path.is_empty()

func can_build_at(pos: Vector2i) -> bool:
	if pos == entrance or pos == exit:
		return false
	
	var temp_blocked = blocked_positions.duplicate()
	temp_blocked.append(pos)
	
	var test_astar = AStarGrid2D.new()
	test_astar.region = Rect2i(Vector2i.ZERO, map_size)
	test_astar.cell_size = tile_size
	
	for blocked in temp_blocked:
		test_astar.set_point_solid(blocked, true)
	
	var test_path = test_astar.get_id_path(entrance, exit)
	return not test_path.is_empty()

func reset():
	blocked_positions.clear()
	current_path.clear()
	setup_astar()

func get_current_path() -> Array[Vector2i]:
	return current_path.duplicate()

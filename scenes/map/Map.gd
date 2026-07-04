extends Node2D

enum TileType {
	EMPTY,
	FLOOR,
	PATH,
	ENTRANCE,
	EXIT,
	BLOCKED,
	WATER
}

@export var map_width: int = 20
@export var map_height: int = 15
@export var tile_size: int = 32

@onready var tile_layer: Node2D = $TileLayer
@onready var path_visualizer: Node2D = $PathVisualizer

var entrance_pos: Vector2i = Vector2i.ZERO
var exit_pos: Vector2i = Vector2i.ZERO
var map_data: Array = []

signal map_generated()

func _ready():
	generate_map()

func generate_map():
	map_data = []
	for y in range(map_height):
		var row = []
		for x in range(map_width):
			row.append(TileType.EMPTY)
		map_data.append(row)
	
	place_entrance_and_exit()
	generate_path()
	fill_remaining()
	draw_map()
	
	PathManager.set_map_size(map_width, map_height)
	PathManager.set_tile_size(Vector2(tile_size, tile_size))
	PathManager.set_entrance(entrance_pos)
	PathManager.set_exit(exit_pos)
	PathManager.calculate_path()
	
	WaveManager.set_spawn_point(map_to_world(entrance_pos))
	
	emit_signal("map_generated")

func place_entrance_and_exit():
	entrance_pos = Vector2i(int(rand_range(0, map_width / 3)), int(rand_range(0, map_height - 1)))
	exit_pos = Vector2i(int(rand_range(map_width * 2 / 3, map_width - 1)), int(rand_range(0, map_height - 1)))
	
	map_data[entrance_pos.y][entrance_pos.x] = TileType.ENTRANCE
	map_data[exit_pos.y][exit_pos.x] = TileType.EXIT

func generate_path():
	var current = entrance_pos
	var path: Array[Vector2i] = [current]
	
	while current != exit_pos:
		var neighbors = get_valid_neighbors(current, path)
		
		if neighbors.is_empty():
			generate_map()
			return
		
		var next = neighbors[int(rand_range(0, neighbors.size() - 1))]
		path.append(next)
		
		if next != exit_pos:
			map_data[next.y][next.x] = TileType.PATH
		current = next

func get_valid_neighbors(pos: Vector2i, path: Array[Vector2i]) -> Array[Vector2i]:
	var neighbors: Array[Vector2i] = []
	var directions = [Vector2i(1, 0), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(0, -1)]
	
	for dir in directions:
		var new_pos = pos + dir
		
		if is_valid_position(new_pos) and not path.has(new_pos):
			if new_pos == exit_pos or map_data[new_pos.y][new_pos.x] == TileType.EMPTY:
				neighbors.append(new_pos)
	
	return neighbors

func is_valid_position(pos: Vector2i) -> bool:
	return pos.x >= 0 and pos.x < map_width and pos.y >= 0 and pos.y < map_height

func fill_remaining():
	for y in range(map_height):
		for x in range(map_width):
			if map_data[y][x] == TileType.EMPTY:
				var rand_val = randf()
				if rand_val < 0.05:
					map_data[y][x] = TileType.BLOCKED
				elif rand_val < 0.10:
					map_data[y][x] = TileType.WATER
				else:
					map_data[y][x] = TileType.FLOOR

func draw_map():
	tile_layer.clear_children()
	
	for y in range(map_height):
		for x in range(map_width):
			var tile_type = map_data[y][x]
			var tile_color = get_tile_color(tile_type)
			
			if tile_color.a > 0:
				var rect = ColorRect.new()
				rect.color = tile_color
				rect.rect_size = Vector2(tile_size, tile_size)
				rect.position = Vector2(x * tile_size, y * tile_size)
				tile_layer.add_child(rect)

func get_tile_color(tile_type: TileType) -> Color:
	match tile_type:
		TileType.FLOOR: return Color(0.1, 0.1, 0.2, 1)
		TileType.PATH: return Color(0.05, 0.05, 0.15, 1)
		TileType.ENTRANCE: return Color(1, 0.2, 0.2, 1)
		TileType.EXIT: return Color(0.2, 0.5, 1, 1)
		TileType.BLOCKED: return Color(0.3, 0.3, 0.3, 1)
		TileType.WATER: return Color(0, 0.3, 0.5, 1)
	return Color(0, 0, 0, 0)

func map_to_world(pos: Vector2i) -> Vector2:
	return Vector2(pos.x * tile_size + tile_size / 2, pos.y * tile_size + tile_size / 2)

func world_to_map(pos: Vector2) -> Vector2i:
	return Vector2i(int(pos.x / tile_size), int(pos.y / tile_size))

func can_build_at(pos: Vector2i) -> bool:
	if not is_valid_position(pos):
		return false
	
	var tile_type = map_data[pos.y][pos.x]
	return tile_type == TileType.FLOOR and PathManager.can_build_at(pos)

func get_tile_type(pos: Vector2i) -> TileType:
	if not is_valid_position(pos):
		return TileType.EMPTY
	return map_data[pos.y][pos.x]

func get_world_size() -> Vector2:
	return Vector2(map_width * tile_size, map_height * tile_size)

func draw_path():
	var path = PathManager.get_world_path()
	path_visualizer.clear_children()
	
	if path.size() > 1:
		var line = Line2D.new()
		line.width = 3
		line.color = Color(0, 1, 0, 0.7)
		line.points = path
		path_visualizer.add_child(line)

func on_path_updated(path: Array[Vector2i]):
	draw_path()

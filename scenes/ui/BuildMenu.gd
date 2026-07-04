extends CanvasLayer

@export var tower_scenes: Array[PackedScene] = []
@export var tower_names: Array[String] = []
@export var tower_costs: Array[int] = []

@onready var build_panel: VBoxContainer = $BuildPanel
@onready var tower_buttons: HBoxContainer = $BuildPanel/TowerButtons
@onready var info_label: Label = $BuildPanel/InfoLabel

var selected_tower_type: int = -1
var map_node: Node2D = null

func _ready():
	setup_tower_buttons()
	
	EconomyManager.connect("gold_changed", self, "_on_gold_changed")
	
	for i in range(tower_buttons.get_child_count()):
		var button = tower_buttons.get_child(i)
		button.connect("pressed", self, "_on_tower_button_pressed", [i])

func setup_tower_buttons():
	for i in range(tower_scenes.size()):
		var button = Button.new()
		button.text = "%s (%d)" % [tower_names[i], tower_costs[i]]
		button.size = Vector2(100, 40)
		
		if not EconomyManager.can_afford(tower_costs[i]):
			button.disabled = true
		
		tower_buttons.add_child(button)

func _on_tower_button_pressed(index: int):
	if EconomyManager.can_afford(tower_costs[index]):
		selected_tower_type = index
		info_label.text = "已选择: %s - 点击地图放置" % tower_names[index]
	else:
		info_label.text = "金币不足!"

func _on_gold_changed(new_gold: int):
	for i in range(tower_buttons.get_child_count()):
		var button = tower_buttons.get_child(i)
		button.disabled = not EconomyManager.can_afford(tower_costs[i])

func set_map_node(node: Node2D):
	map_node = node

func get_selected_tower_scene() -> PackedScene:
	if selected_tower_type >= 0 and selected_tower_type < tower_scenes.size():
		return tower_scenes[selected_tower_type]
	return null

func get_selected_tower_cost() -> int:
	if selected_tower_type >= 0 and selected_tower_type < tower_costs.size():
		return tower_costs[selected_tower_type]
	return 0

func clear_selection():
	selected_tower_type = -1
	info_label.text = "选择一座塔建造"

func _unhandled_input(event: InputEvent):
	if event is InputEventMouseButton and event.pressed:
		if selected_tower_type >= 0 and map_node:
			var mouse_pos = get_global_mouse_position()
			var map_pos = map_node.world_to_map(mouse_pos)
			
			if map_node.can_build_at(map_pos):
				if EconomyManager.spend_gold(tower_costs[selected_tower_type]):
					place_tower(mouse_pos, map_pos)
					clear_selection()
				else:
					info_label.text = "金币不足!"
			else:
				info_label.text = "无法在此处建造!"

func place_tower(world_pos: Vector2, map_pos: Vector2i):
	var scene = tower_scenes[selected_tower_type]
	var tower = scene.instantiate()
	
	tower.global_position = world_pos
	tower.set_grid_position(map_pos)
	
	get_tree().root.add_child(tower)
	GameManager.add_tower(tower)
	
	tower.emit_signal("tower_built")

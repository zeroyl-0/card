extends Node2D

@onready var map_node: Node2D = $Map
@onready var hud: CanvasLayer = $HUD
@onready var build_menu: CanvasLayer = $BuildMenu
@onready var game_over_screen: CanvasLayer = $GameOverScreen
@onready var victory_screen: CanvasLayer = $VictoryScreen
@onready var camera: Camera2D = $Camera2D

func _ready():
	build_menu.set_map_node(map_node)
	
	GameManager.connect("state_changed", self, "_on_state_changed")
	WaveManager.connect("spawning_complete", GameManager, "on_wave_spawning_complete")
	WaveManager.connect("enemy_spawned", self, "_on_enemy_spawned")
	
	map_node.connect("map_generated", self, "_on_map_generated")
	
	GameManager.change_state(GameManager.GameState.PRE_WAVE)

func _on_state_changed(new_state: GameManager.GameState):
	match new_state:
		GameManager.GameState.PRE_WAVE:
			build_menu.visible = true
			hud.visible = true
		GameManager.GameState.SPAWNING:
			build_menu.visible = true
		GameManager.GameState.FIGHTING:
			build_menu.visible = true
		GameManager.GameState.POST_WAVE:
			build_menu.visible = true
			show_post_wave_reward()
		GameManager.GameState.GAME_OVER:
			build_menu.visible = false
		GameManager.GameState.VICTORY:
			build_menu.visible = false

func _on_map_generated():
	camera.position = map_node.get_world_size() / 2

func _on_enemy_spawned(enemy: Node2D):
	if enemy.has_method("connect"):
		enemy.connect("enemy_died", self, "_on_enemy_died")
		enemy.connect("enemy_reached_exit", self, "_on_enemy_reached_exit")

func _on_enemy_died(enemy: EnemyBase):
	hud.update_enemy_count(GameManager.get_live_enemies_count())

func _on_enemy_reached_exit(enemy: EnemyBase):
	hud.update_enemy_count(GameManager.get_live_enemies_count())

func show_post_wave_reward():
	pass

func _unhandled_input(event: InputEvent):
	if event is InputEventKey and event.pressed:
		if event.keycode == KEY_SPACE:
			if GameManager.current_state == GameManager.GameState.PRE_WAVE:
				GameManager.start_wave()
			elif GameManager.current_state == GameManager.GameState.POST_WAVE:
				GameManager.change_state(GameManager.GameState.PRE_WAVE)

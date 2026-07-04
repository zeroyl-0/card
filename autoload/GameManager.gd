extends Node

class_name GameManager

enum GameState {
	MENU,
	PRE_WAVE,
	SPAWNING,
	FIGHTING,
	POST_WAVE,
	BOSS,
	GAME_OVER,
	VICTORY
}

var current_state: GameState = GameState.MENU
var current_wave: int = 0
var player_lives: int = 20
var total_score: int = 0
var max_waves: int = 5
var is_paused: bool = false

var towers: Array = []
var enemies: Array = []

signal state_changed(new_state: GameState)
signal wave_started(wave_number: int)
signal wave_cleared(wave_number: int, reward_gold: int)
signal enemy_killed(enemy: Node2D, reward: int)
signal enemy_reached_exit(enemy: Node2D)
signal life_changed(new_lives: int)
signal score_changed(new_score: int)
signal game_over()
signal victory()

func _ready():
	reset_game()

func reset_game():
	current_wave = 0
	player_lives = 20
	total_score = 0
	towers.clear()
	enemies.clear()
	change_state(GameState.MENU)

func change_state(new_state: GameState):
	current_state = new_state
	emit_signal("state_changed", new_state)
	
	match new_state:
		GameState.PRE_WAVE:
			WaveManager.prepare_wave(current_wave + 1)
		GameState.SPAWNING:
			WaveManager.start_spawning()
		GameState.POST_WAVE:
			show_reward()
		GameState.GAME_OVER:
			emit_signal("game_over")
		GameState.VICTORY:
			emit_signal("victory")

func start_wave():
	if current_state != GameState.PRE_WAVE:
		return
	
	current_wave += 1
	emit_signal("wave_started", current_wave)
	change_state(GameState.SPAWNING)

func on_wave_spawning_complete():
	change_state(GameState.FIGHTING)

func on_all_enemies_defeated():
	var reward = WaveManager.get_wave_reward(current_wave)
	EconomyManager.add_gold(reward)
	emit_signal("wave_cleared", current_wave, reward)
	
	if current_wave >= max_waves:
		change_state(GameState.VICTORY)
	else:
		change_state(GameState.POST_WAVE)

func on_enemy_killed(enemy: Node2D, reward: int):
	emit_signal("enemy_killed", enemy, reward)
	total_score += reward
	emit_signal("score_changed", total_score)
	
	if enemies.has(enemy):
		enemies.erase(enemy)
	
	check_wave_complete()

func on_enemy_reached_exit(enemy: Node2D):
	emit_signal("enemy_reached_exit", enemy)
	player_lives -= 1
	emit_signal("life_changed", player_lives)
	
	if enemies.has(enemy):
		enemies.erase(enemy)
	
	if player_lives <= 0:
		change_state(GameState.GAME_OVER)
	else:
		check_wave_complete()

func check_wave_complete():
	if current_state == GameState.FIGHTING and enemies.is_empty():
		on_all_enemies_defeated()

func add_tower(tower: Node2D):
	towers.append(tower)

func remove_tower(tower: Node2D):
	if towers.has(tower):
		towers.erase(tower)

func add_enemy(enemy: Node2D):
	enemies.append(enemy)

func remove_enemy(enemy: Node2D):
	if enemies.has(enemy):
		enemies.erase(enemy)

func show_reward():
	pass

func toggle_pause():
	is_paused = !is_paused
	get_tree().paused = is_paused

func get_live_enemies_count() -> int:
	return enemies.size()

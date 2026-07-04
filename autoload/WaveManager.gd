extends Node

class_name WaveManager

var current_wave_data: Dictionary = {}
var spawned_count: int = 0
var total_to_spawn: int = 0
var spawn_timer: float = 0.0
var spawn_interval: float = 1.5
var is_spawning: bool = false

var enemy_scene: PackedScene = null
var spawn_point: Vector2 = Vector2.ZERO

signal wave_prepared(wave_number: int, data: Dictionary)
signal spawning_complete()
signal enemy_spawned(enemy: Node2D)

func _ready():
	enemy_scene = load("res://scenes/enemies/EnemyWalker.tscn")

func _process(delta):
	if is_spawning and spawned_count < total_to_spawn:
		spawn_timer += delta
		if spawn_timer >= spawn_interval:
			spawn_timer = 0.0
			spawn_enemy()

func prepare_wave(wave_number: int):
	current_wave_data = generate_wave_data(wave_number)
	spawned_count = 0
	total_to_spawn = current_wave_data.enemy_count
	spawn_interval = current_wave_data.spawn_interval
	emit_signal("wave_prepared", wave_number, current_wave_data)

func generate_wave_data(wave_number: int) -> Dictionary:
	var data = {}
	data.wave_number = wave_number
	data.enemy_count = 5 + wave_number * 3
	data.spawn_interval = max(0.3, 1.5 - wave_number * 0.1)
	data.reward_gold = 20 + wave_number * 5
	data.enemy_type = "walker"
	data.enemy_health = 50 * pow(1.25, wave_number - 1)
	data.enemy_speed = 50.0
	data.elite_count = 0
	
	if wave_number >= 3:
		data.elite_count = 1
	
	return data

func start_spawning():
	is_spawning = true
	spawn_timer = 0.0

func spawn_enemy():
	if spawned_count >= total_to_spawn:
		is_spawning = false
		emit_signal("spawning_complete")
		return
	
	if enemy_scene and spawn_point != Vector2.ZERO:
		var enemy = enemy_scene.instantiate()
		enemy.global_position = spawn_point
		get_tree().root.add_child(enemy)
		GameManager.add_enemy(enemy)
		emit_signal("enemy_spawned", enemy)
		spawned_count += 1

func stop_spawning():
	is_spawning = false

func set_spawn_point(point: Vector2):
	spawn_point = point

func get_wave_reward(wave_number: int) -> int:
	return 20 + wave_number * 5

func get_current_wave_data() -> Dictionary:
	return current_wave_data

func is_wave_complete() -> bool:
	return spawned_count >= total_to_spawn and not is_spawning

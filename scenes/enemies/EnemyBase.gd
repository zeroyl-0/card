extends CharacterBody2D

class_name EnemyBase

enum EnemyType {
	WALKER,
	RUNNER,
	TANK,
	FLYER,
	HEALER,
	SPLITTER,
	STEALTH
}

enum ArmorType {
	NONE,
	LIGHT,
	HEAVY,
	MAGIC_IMMUNE
}

@export var enemy_type: EnemyType = EnemyType.WALKER
@export var max_health: float = 50.0
@export var base_speed: float = 50.0
@export var armor_type: ArmorType = ArmorType.NONE
@export var kill_reward: int = 3
@export var can_fly: bool = false

@onready var health_component: HealthComponent = $HealthComponent
@onready var sprite: Sprite2D = $Sprite2D

var current_speed: float = 0.0
var status_effects: Dictionary = {}
var path_progress: float = 0.0

signal enemy_died(enemy: EnemyBase)
signal enemy_reached_exit(enemy: EnemyBase)

func _ready():
	health_component.max_health = max_health
	health_component.current_health = max_health
	current_speed = base_speed
	
	health_component.connect("died", self, "_on_died")

func _process(delta):
	if not health_component.is_alive():
		return
	
	apply_status_effects(delta)
	
	if can_fly:
		fly_to_exit(delta)
	else:
		move_along_path(delta)

func apply_status_effects(delta):
	var speed_multiplier = 1.0
	
	for effect in status_effects:
		match effect:
			"slow":
				speed_multiplier *= status_effects[effect]
			"poison":
				health_component.damage(status_effects[effect] * delta)
			"freeze":
				speed_multiplier = 0
	
	current_speed = base_speed * speed_multiplier

func move_along_path(delta):
	var path = PathManager.get_world_path()
	
	if path.size() < 2:
		return
	
	path_progress += delta * current_speed / 100.0
	
	if path_progress >= 1.0:
		reach_exit()
		return
	
	var point_index = int(path_progress * (path.size() - 1))
	var next_point_index = min(point_index + 1, path.size() - 1)
	
	var t = (path_progress * (path.size() - 1)) % 1.0
	var target_pos = path[point_index].linear_interpolate(path[next_point_index], t)
	
	look_at(target_pos)
	global_position = global_position.move_toward(target_pos, current_speed * delta)

func fly_to_exit(delta):
	var exit_world = PathManager.get_world_path().last() if PathManager.get_world_path().size() > 0 else global_position
	
	look_at(exit_world)
	global_position = global_position.move_toward(exit_world, current_speed * delta)
	
	if global_position.distance_to(exit_world) < 10:
		reach_exit()

func take_damage(amount: float, damage_type: String):
	var final_damage = calculate_damage(amount, damage_type)
	health_component.damage(final_damage)

func calculate_damage(amount: float, damage_type: String) -> float:
	match armor_type:
		ArmorType.LIGHT:
			return amount * (0.8 if damage_type == "physical" else 1.2)
		ArmorType.HEAVY:
			return amount * (0.5 if damage_type == "physical" else 1.5)
		ArmorType.MAGIC_IMMUNE:
			return amount * (2.0 if damage_type == "physical" else 0.0)
	
	return amount

func apply_status(effect: String, value: float, duration: float):
	status_effects[effect] = value
	await get_tree().create_timer(duration).timeout
	if status_effects.has(effect):
		status_effects.erase(effect)

func _on_died():
	EconomyManager.add_kill_reward(kill_reward)
	emit_signal("enemy_died", self)
	GameManager.on_enemy_killed(self, kill_reward)
	queue_free()

func reach_exit():
	emit_signal("enemy_reached_exit", self)
	GameManager.on_enemy_reached_exit(self)
	queue_free()

func is_enemy() -> bool:
	return true

func get_progress() -> float:
	return path_progress

func set_health(health: float):
	health_component.set_health(health)

func get_health() -> float:
	return health_component.current_health

func is_alive() -> bool:
	return health_component.is_alive()

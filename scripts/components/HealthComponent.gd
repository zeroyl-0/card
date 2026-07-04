extends Node

class_name HealthComponent

@export var max_health: float = 100.0
@export var current_health: float = 100.0

signal health_changed(new_health: float)
signal died()

func _ready():
	current_health = max_health

func damage(amount: float):
	current_health -= amount
	
	if current_health < 0:
		current_health = 0
	
	emit_signal("health_changed", current_health)
	
	if current_health <= 0:
		emit_signal("died")

func heal(amount: float):
	current_health += amount
	
	if current_health > max_health:
		current_health = max_health
	
	emit_signal("health_changed", current_health)

func set_health(amount: float):
	current_health = clamp(amount, 0, max_health)
	emit_signal("health_changed", current_health)

func get_health_percent() -> float:
	return current_health / max_health

func is_alive() -> bool:
	return current_health > 0

func reset():
	current_health = max_health
	emit_signal("health_changed", current_health)

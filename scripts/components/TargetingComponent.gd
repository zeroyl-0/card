extends Node

class_name TargetingComponent

enum TargetingMode {
	FIRST,
	LAST,
	STRONGEST,
	WEAKEST,
	CLOSEST
}

@export var targeting_mode: TargetingMode = TargetingMode.FIRST
@export var range_component: RangeComponent = null

func _ready():
	if not range_component:
		range_component = get_parent().get_node_or_null("RangeComponent")

func find_target() -> Node2D:
	if not range_component:
		return null
	
	var enemies = range_component.get_overlapping_enemies()
	
	if enemies.is_empty():
		return null
	
	match targeting_mode:
		TargetingMode.FIRST:
			return find_first(enemies)
		TargetingMode.LAST:
			return find_last(enemies)
		TargetingMode.STRONGEST:
			return find_strongest(enemies)
		TargetingMode.WEAKEST:
			return find_weakest(enemies)
		TargetingMode.CLOSEST:
			return find_closest(enemies)
	
	return enemies[0]

func find_first(enemies: Array) -> Node2D:
	var first = null
	var max_progress = -1
	
	for enemy in enemies:
		if enemy.has_method("get_progress"):
			var progress = enemy.get_progress()
			if progress > max_progress:
				max_progress = progress
				first = enemy
	
	return first

func find_last(enemies: Array) -> Node2D:
	var last = null
	var min_progress = 2.0
	
	for enemy in enemies:
		if enemy.has_method("get_progress"):
			var progress = enemy.get_progress()
			if progress < min_progress:
				min_progress = progress
				last = enemy
	
	return last

func find_strongest(enemies: Array) -> Node2D:
	var strongest = null
	var max_health = 0
	
	for enemy in enemies:
		var health_comp = enemy.get_node_or_null("HealthComponent")
		if health_comp:
			if health_comp.current_health > max_health:
				max_health = health_comp.current_health
				strongest = enemy
	
	return strongest

func find_weakest(enemies: Array) -> Node2D:
	var weakest = null
	var min_health = 99999
	
	for enemy in enemies:
		var health_comp = enemy.get_node_or_null("HealthComponent")
		if health_comp:
			if health_comp.current_health < min_health:
				min_health = health_comp.current_health
				weakest = enemy
	
	return weakest

func find_closest(enemies: Array) -> Node2D:
	var closest = null
	var min_distance = 99999
	
	var tower_pos = range_component.global_position
	
	for enemy in enemies:
		var distance = tower_pos.distance_to(enemy.global_position)
		if distance < min_distance:
			min_distance = distance
			closest = enemy
	
	return closest

func set_targeting_mode(mode: TargetingMode):
	targeting_mode = mode

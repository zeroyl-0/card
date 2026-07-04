extends Area2D

class_name TowerBase

enum TowerType {
	ARROW,
	CANNON,
	ICE,
	ELECTRIC,
	POISON,
	LIGHT
}

@export var tower_type: TowerType = TowerType.ARROW
@export var cost: int = 50
@export var damage: float = 10.0
@export var range: float = 150.0
@export var fire_interval: float = 0.5
@export var damage_type: String = "physical"
@export var projectile_scene: PackedScene = null

@export var upgrade_branch: int = 0
@export var level: int = 1

@onready var range_component: RangeComponent = $RangeComponent
@onready var targeting_component: TargetingComponent = $TargetingComponent
@onready var sprite: ColorRect = $Sprite
@onready var glow: ColorRect = $Glow

var target: EnemyBase = null
var cooldown: float = 0.0
var grid_position: Vector2i = Vector2i.ZERO

signal tower_built()
signal tower_upgraded(new_level: int)
signal tower_sold()
signal target_acquired(enemy: EnemyBase)
signal target_lost()

func _ready():
	range_component.set_range(range)
	targeting_component.range_component = range_component
	
	connect("body_entered", self, "_on_body_entered")
	connect("body_exited", self, "_on_body_exited")

func _process(delta):
	if cooldown > 0:
		cooldown -= delta
		return
	
	target = targeting_component.find_target()
	
	if target:
		attack()
		cooldown = fire_interval

func attack():
	if not target or not target.is_alive():
		return
	
	if projectile_scene:
		shoot_projectile()
	else:
		apply_damage_directly()

func shoot_projectile():
	var projectile = projectile_scene.instantiate()
	projectile.set_target(target)
	projectile.set_damage(damage)
	projectile.set_damage_type(damage_type)
	projectile.global_position = global_position
	get_tree().root.add_child(projectile)

func apply_damage_directly():
	if target:
		target.take_damage(damage, damage_type)

func upgrade(branch: int) -> bool:
	if level >= 3:
		return false
	
	upgrade_branch = branch
	level += 1
	apply_upgrade_effects()
	
	emit_signal("tower_upgraded", level)
	return true

func apply_upgrade_effects():
	match tower_type:
		TowerType.ARROW:
			if level == 2:
				if upgrade_branch == 1:
					damage *= 2.0
					range *= 1.5
					fire_interval *= 1.3
				elif upgrade_branch == 2:
					fire_interval *= 0.4
					damage *= 0.7
					range *= 0.8
				elif upgrade_branch == 3:
					damage *= 0.8
			if level == 3:
				if upgrade_branch == 1:
					pass
				elif upgrade_branch == 2:
					pass
				elif upgrade_branch == 3:
					pass
	
	range_component.set_range(range)

func sell() -> int:
	var sell_price = int(cost * 0.7)
	EconomyManager.add_gold(sell_price)
	PathManager.remove_blocked_position(grid_position)
	GameManager.remove_tower(self)
	emit_signal("tower_sold")
	queue_free()
	return sell_price

func set_grid_position(pos: Vector2i):
	grid_position = pos
	PathManager.add_blocked_position(pos)

func get_grid_position() -> Vector2i:
	return grid_position

func get_sell_price() -> int:
	return int(cost * 0.7)

func _on_body_entered(body: Node2D):
	if body.has_method("is_enemy") and body.is_enemy():
		pass

func _on_body_exited(body: Node2D):
	if body == target:
		target = null
		emit_signal("target_lost")

func get_total_cost() -> int:
	var total = cost
	if level > 1:
		total += int(cost * 0.5)
	if level > 2:
		total += int(cost * 0.5)
	return total

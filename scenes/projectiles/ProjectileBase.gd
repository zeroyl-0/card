extends Area2D

class_name ProjectileBase

@export var speed: float = 300.0
@export var damage: float = 10.0
@export var damage_type: String = "physical"
@export var lifetime: float = 2.0

@onready var sprite: Sprite2D = $Sprite2D

var target: EnemyBase = null
var lifetime_timer: float = 0.0

signal hit(enemy: EnemyBase, damage: float)
signal missed()

func _ready():
	connect("body_entered", self, "_on_body_entered")

func _process(delta):
	lifetime_timer += delta
	
	if lifetime_timer >= lifetime:
		queue_free()
		emit_signal("missed")
		return
	
	if target and target.is_alive():
		look_at(target.global_position)
		global_position = global_position.move_toward(target.global_position, speed * delta)
		if global_position.distance_to(target.global_position) < 10:
			hit_target(target)
	else:
		queue_free()
		emit_signal("missed")

func set_target(enemy: EnemyBase):
	target = enemy

func set_damage(new_damage: float):
	damage = new_damage

func set_damage_type(new_type: String):
	damage_type = new_type

func hit_target(enemy: EnemyBase):
	enemy.take_damage(damage, damage_type)
	emit_signal("hit", enemy, damage)
	queue_free()

func _on_body_entered(body: Node2D):
	if body == target:
		hit_target(body)

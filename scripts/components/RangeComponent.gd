extends Area2D

class_name RangeComponent

@export var range: float = 100.0
@export var show_range: bool = true

@onready var collision_shape: CollisionShape2D = $CollisionShape2D
@onready var range_visual: ColorRect = $RangeVisual

func _ready():
	update_range()

func update_range():
	var circle = CircleShape2D.new()
	circle.radius = range
	collision_shape.shape = circle
	
	if show_range:
		range_visual.visible = true
		range_visual.rect_size = Vector2(range * 2, range * 2)
		range_visual.position = Vector2(-range, -range)
	else:
		range_visual.visible = false

func set_range(new_range: float):
	range = new_range
	update_range()

func get_range() -> float:
	return range

func is_in_range(target: Node2D) -> bool:
	return global_position.distance_to(target.global_position) <= range

func get_overlapping_enemies() -> Array:
	var bodies = get_overlapping_bodies()
	var enemies: Array = []
	
	for body in bodies:
		if body.has_method("is_enemy") and body.is_enemy():
			enemies.append(body)
	
	return enemies

extends TowerBase

@export var crit_chance: float = 0.1
@export var crit_multiplier: float = 2.0

func _ready():
	tower_type = TowerType.ARROW
	cost = 50
	damage = 12.0
	range = 150.0
	fire_interval = 0.5
	damage_type = "physical"
	
	projectile_scene = load("res://scenes/projectiles/Arrow.tscn")
	
	super._ready()

func attack():
	if not target or not target.is_alive():
		return
	
	var final_damage = damage
	
	if randf() < crit_chance:
		final_damage *= crit_multiplier
	
	if projectile_scene:
		var projectile = projectile_scene.instantiate()
		projectile.set_target(target)
		projectile.set_damage(final_damage)
		projectile.set_damage_type(damage_type)
		projectile.global_position = global_position
		get_tree().root.add_child(projectile)
	else:
		target.take_damage(final_damage, damage_type)

func apply_upgrade_effects():
	super.apply_upgrade_effects()
	
	match upgrade_branch:
		1:
			if level == 2:
				crit_chance = 0.2
				crit_multiplier = 2.5
			if level == 3:
				crit_chance = 0.3
				crit_multiplier = 3.0
		2:
			if level == 2:
				crit_chance = 0.05
			if level == 3:
				crit_chance = 0.1
		3:
			if level == 2:
				crit_chance = 0.15
			if level == 3:
				crit_chance = 0.2

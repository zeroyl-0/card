extends EnemyBase

func _ready():
	enemy_type = EnemyType.WALKER
	max_health = 50.0
	base_speed = 50.0
	armor_type = ArmorType.NONE
	kill_reward = 3
	can_fly = false
	
	super._ready()

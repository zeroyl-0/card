extends ProjectileBase

func _ready():
	speed = 400.0
	damage = 12.0
	damage_type = "physical"
	lifetime = 2.0
	
	super._ready()

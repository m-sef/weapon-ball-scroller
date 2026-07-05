extends Skill


func _ready() -> void:
	add_to_group("onSpawn")


func effect() -> void:
	parent.max_hit_points += 1.0
	parent.hit_points = parent.max_hit_points
	
	parent.initial_velocity += parent.initial_velocity.normalized() * 800.0
	parent.linear_velocity = parent.initial_velocity

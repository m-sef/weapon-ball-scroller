extends Skill


func _ready() -> void:
	add_to_group("onSpawn")


func effect() -> void:
	if parent.name == "EnemyBall":
		parent.max_hit_points += 8.0
		parent.hit_points = parent.max_hit_points
		return
	
	parent.max_hit_points += 12.0
	parent.hit_points = parent.max_hit_points

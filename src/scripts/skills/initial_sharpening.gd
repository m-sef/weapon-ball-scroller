extends Skill


func _ready() -> void:
	add_to_group("onSpawn")


func effect() -> void:
	if parent.name == "EnemyBall":
		parent.damage += 0.8
		return
	
	parent.damage += 1.0

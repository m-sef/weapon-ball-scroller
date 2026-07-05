extends Skill


func _ready() -> void:
	add_to_group("onParry")


func effect() -> void:
	if parent.spin_speed <= 0.0:
		parent.spin_speed -= 0.33
	else:
		parent.spin_speed += 0.33

extends Skill


func _ready() -> void:
	add_to_group("onSpawn")


func effect() -> void:
	parent.scale_weapon(0.20)

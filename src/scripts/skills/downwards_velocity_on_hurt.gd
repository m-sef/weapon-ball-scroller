extends Skill


func _ready() -> void:
	add_to_group("onHurt")


func effect() -> void:
	parent.stored_velocity += Vector2.DOWN * 300.0

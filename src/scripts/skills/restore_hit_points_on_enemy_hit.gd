extends Skill


func _ready() -> void:
	add_to_group("onHit")


func effect() -> void:
	parent.heal(parent.damage * 0.2)

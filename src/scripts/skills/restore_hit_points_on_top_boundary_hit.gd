extends Skill


func _ready() -> void:
	add_to_group("onTopBoundaryHit")


func effect() -> void:
	parent.heal(parent.hit_points * 0.035)

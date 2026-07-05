extends Skill


func _on_timer_timeout():
	parent.spin_speed *= 1.05

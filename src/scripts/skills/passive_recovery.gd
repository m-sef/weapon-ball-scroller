extends Skill


func _on_timer_timeout():
	parent.heal(parent.max_hit_points * 0.0050)

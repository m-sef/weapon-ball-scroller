extends Control


func _on_visible_on_screen_notifier_screen_entered():
	Global.max_player_hit_points = 10.0
	Global.player_hit_points = Global.max_player_hit_points
	
	Global.weapons = [
		preload("res://scenes/weapons/sword.tscn")
	]
	Global.skills = [
		
	]
	Global.enemy_weapons = [
		preload("res://scenes/weapons/sword.tscn")
	]
	Global.enemy_skills = [
		
	]
	
	get_tree().call_group("manager", "loop")
	
	$VisibleOnScreenNotifier.queue_free()

extends Control


func _ready() -> void:
	add_to_group("selectSkillPrompt")
	randomize()
	
	var sample : Array = Global.ALL_SKILLS.keys()
	sample.shuffle()
	var i : int = 0
	
	for child in $Margin/VBox.get_children():
		if child.is_in_group("upgradePrompt"):
			child.set_skill(sample[i])
			i += 1


func clear() -> void:
	$Margin/VBox/Skill1/Button.disabled = true
	$Margin/VBox/Skill2/Button.disabled = true
	$Margin/VBox/Skill3/Button.disabled = true
	$Margin/VBox/Heal/HealButton.disabled = true


func _on_heal_button_pressed():
	Global.player_hit_points += Global.max_player_hit_points * 0.8
	Global.player_hit_points = clampf(Global.player_hit_points, 0.0, Global.max_player_hit_points)
	
	get_tree().call_group("selectSkillPrompt", "clear")
	get_tree().call_group("manager", "add_level")
	get_tree().call_group("manager", "clear")

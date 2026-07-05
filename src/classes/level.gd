class_name CombatLevel
extends Node2D

@onready var player_ball : Ball = $PlayerBall
@onready var enemy_ball : Ball = $EnemyBall

var perm_frozen : bool = false


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	
	var num_weapons : int = Global.weapons.size()
	for i in range(num_weapons):
		var angle : float = (TAU / num_weapons) * i
		var new_weapon : Weapon = Global.weapons[i].instantiate()
		new_weapon.rotate(angle)
		player_ball.add_child(new_weapon)
	
	num_weapons = Global.enemy_weapons.size()
	for i in range(num_weapons):
		var angle : float = (TAU / num_weapons) * i
		var new_weapon : Weapon = Global.enemy_weapons[i].instantiate()
		new_weapon.rotate(angle)
		enemy_ball.add_child(new_weapon)
	
	for skill in Global.skills:
		player_ball.add_child(skill.instantiate())
	
	for skill in Global.enemy_skills:
		enemy_ball.add_child(skill.instantiate())
	
	#$EnemyBall/Body.modulate = Color.BLUE
	#$EnemyBall.color = Color.BLUE
	
	call_deferred("_sync_global_player_hit_points")


func _process(_delta) -> void:
	if player_ball == null:
		perm_frozen = true
		
		if enemy_ball == null:
			$UI/Margin2/Box/DrawDisplay.set_visible(true)
		else:
			$UI/Margin2/Box/DefeatDisplay.set_visible(true)
		get_tree().call_group("manager", "add_credits")
		freeze()
		return
	
	$UI/Margin/VBox/HBox/PlayerStatsDisplay/Label.text = "Spin Speed: %.2f\nDamage: %.2f\nHP: %.2f/%.2f" % [
		abs(player_ball.spin_speed),
		player_ball.damage,
		player_ball.hit_points,
		player_ball.max_hit_points
	]
	
	if enemy_ball == null:
		perm_frozen = true
		
		$UI/Margin2/Box/VictoryDisplay.set_visible(true)
		
		get_tree().call_group("manager", "add_upgrade")
		Global.player_hit_points = player_ball.hit_points
		Global.max_player_hit_points = player_ball.max_hit_points
		var available_skills : Array = Global.ALL_SKILLS.keys()
		available_skills.shuffle()
		Global.enemy_skills.push_back(Global.ALL_SKILLS[available_skills.front()].skill)
		freeze()
		return
	
	$UI/Margin/VBox/HBox/EnemyStatsDisplay/Label.text = "Spin Speed: %.2f\nDamage: %.2f\nHP: %.2f/%.2f" % [
		abs(enemy_ball.spin_speed),
		enemy_ball.damage,
		enemy_ball.hit_points,
		enemy_ball.max_hit_points
	]


func freeze() -> void:
	set_process_mode(Node.PROCESS_MODE_DISABLED)


func unfreeze() -> void:
	if not perm_frozen:
		set_process_mode(Node.PROCESS_MODE_ALWAYS)


func _sync_global_player_hit_points() -> void:
	$PlayerBall.set_hit_points(Global.player_hit_points)

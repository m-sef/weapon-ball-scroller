extends Skill


func _ready() -> void:
	add_to_group("onSpawn")


func effect() -> void:
	if parent.name == "EnemyBall":
		Global.enemy_weapons.push_back(preload("res://scenes/weapons/sword.tscn"))
		Global.enemy_skills.erase(preload("res://scenes/skills/add_sword_on_spawn.tscn"))
		return
	Global.weapons.push_back(preload("res://scenes/weapons/sword.tscn"))
	Global.skills.erase(preload("res://scenes/skills/add_sword_on_spawn.tscn"))

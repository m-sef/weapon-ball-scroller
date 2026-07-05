extends Node

const ALL_WEAPONS : Dictionary = {
	"sword" : {
		"icon" : preload("res://assets/textures/weapons/sword.png"),
		"name" : "Sword",
		"description" : "A sword will spin around your ball and inflict damage upon your opponent",
		"weapon" : preload("res://scenes/weapons/sword.tscn")
	}
}

const ALL_SKILLS : Dictionary = {
	"restoreHitPointsOnTopBoundaryHit" : {
		"icon" : preload("res://assets/textures/icons/icon1.png"),
		"name" : "As Above",
		"description" : "Recover 3.5% of your HP when hitting the top wall",
		"skill" : preload("res://scenes/skills/restore_hit_points_on_top_boundary_hit.tscn")
	},
	"restoreHitPointsOnEnemyHit" : {
		"icon" : preload("res://assets/textures/icons/icon1.png"),
		"name" : "Life Steal",
		"description" : "Heal 20% of damage dealt",
		"skill" : preload("res://scenes/skills/restore_hit_points_on_enemy_hit.tscn")
	},
	"increaseSpinSpeedOnParry" : {
		"icon" : preload("res://assets/textures/icons/icon2.png"),
		"name" : "Parrying Increases Spin Speed",
		"description" : "Parrying increases spin speed by 0.33",
		"skill" : preload("res://scenes/skills/increase_spin_speed_on_parry.tscn")
	},
	"increaseWeaponSizeOnSpawn" : {
		"icon" : preload("res://assets/textures/icons/icon3.png"),
		"name" : "Larger Sword",
		"description" : "Permanently increases weapon size by 20%",
		"skill" : preload("res://scenes/skills/increase_weapon_size_on_spawn.tscn")
	},
	"greatlyIncreaseWeaponSizeOnSpawn" : {
		"icon" : preload("res://assets/textures/icons/icon3.png"),
		"name" : "Dragonslayer",
		"description" : "Permanently increases weapon size by 30% and damage by 0.5",
		"skill" : preload("res://scenes/skills/greatly_increase_weapon_size_on_spawn.tscn")
	},
	"increaseVelocityOnSpawn" : {
		"icon" : preload("res://assets/textures/icons/icon4.png"),
		"name" : "Boosted Vitality",
		"description" : "Permanently increased maximum HP by 1.0, and start with a significant burst of speed",
		"skill" : preload("res://scenes/skills/increase_velocity_on_spawn.tscn")
	},
	"increaseMaxHitPointsOnSpawn" : {
		"icon" : preload("res://assets/textures/icons/icon1.png"),
		"name" : "Max HP Boost",
		"description" : "Permanently increases maximum HP by 5.0",
		"skill" : preload("res://scenes/skills/increase_max_hit_points_on_spawn.tscn")
	},
	"greatlyIncreaseMaxHitPointsOnSpawn" : {
		"icon" : preload("res://assets/textures/icons/icon1.png"),
		"name" : "Great Max HP Boost",
		"description" : "Permanently increases maximum HP by 12.0. How fortuitous!",
		"skill" : preload("res://scenes/skills/greatly_increase_max_hit_points_on_spawn.tscn")
	},
	"increaseDamageOnEnemyHit" : {
		"icon" : preload("res://assets/textures/icons/icon3.png"),
		"name" : "Ramp Up Damage",
		"description" : "Increases damage by 0.50 with every hit",
		"skill" : preload("res://scenes/skills/increase_damage_on_enemy_hit.tscn")
	},
	"addSwordOnSpawn" : {
		"icon" : preload("res://assets/textures/icons/icon3.png"),
		"name" : "Postponed Sword Delivery",
		"description" : "Gives you another sword. Unfortunately, due to a technical blunder, you will get it the turn after you take this skill",
		"skill" : preload("res://scenes/skills/add_sword_on_spawn.tscn")
	},
	"passiveRecovery" : {
		"icon" : preload("res://assets/textures/icons/icon1.png"),
		"name" : "Regeneration",
		"description" : "Passively heal 0.50% of your HP every second",
		"skill" : preload("res://scenes/skills/passive_recovery.tscn")
	},
	"downwardsVelocityOnHurt" : {
		"icon" : preload("res://assets/textures/icons/icon4.png"),
		"name" : "So Below",
		"description" : "Taking damage increases your downwards momentum",
		"skill" : preload("res://scenes/skills/downwards_velocity_on_hurt.tscn")
	},
	"initialSharpening" : {
		"icon" : preload("res://assets/textures/icons/icon3.png"),
		"name" : "Initial Sharpening",
		"description" : "Permanently increases damage by 1.0",
		"skill" : preload("res://scenes/skills/initial_sharpening.tscn")
	},
	"periodicSharpening" : {
		"icon" : preload("res://assets/textures/icons/icon3.png"),
		"name" : "Periodic Sharpening",
		"description" : "Increases damage by 0.04 every second",
		"skill" : preload("res://scenes/skills/periodic_sharpening.tscn")
	},
	"gradualAcceleration" : {
		"icon" : preload("res://assets/textures/icons/icon2.png"),
		"name" : "Gradual Acceleration",
		"description" : "Increases spin speed by 0.5% every second",
		"skill" : preload("res://scenes/skills/gradual_acceleration.tscn")
	}
}

var weapons_pool : Array[String] = ["sword"]
var upgrades_pool : Array[String]
var weapons : Array[PackedScene] = [
	preload("res://scenes/weapons/sword.tscn")
]
var skills : Array[PackedScene] = [
	
]
var enemy_weapons : Array[PackedScene] = [
	preload("res://scenes/weapons/sword.tscn")
]
var enemy_skills : Array[PackedScene] = [
	
]
var max_player_hit_points : float = 10.0
var player_hit_points : float = 10.0


func _ready() -> void:
	randomize()

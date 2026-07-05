extends PanelContainer

var upgrade_name : String


func _ready() -> void:
	add_to_group("upgradePrompt")


func set_skill(skill_name : String) -> void:
	$Margin/HBox/Icon.texture = Global.ALL_SKILLS[skill_name].icon
	$Margin/HBox/VBox/Name.text = Global.ALL_SKILLS[skill_name].name
	$Margin/HBox/VBox/Description.text = Global.ALL_SKILLS[skill_name].description
	upgrade_name = skill_name


func _on_button_pressed():
	Global.skills.push_back(Global.ALL_SKILLS[upgrade_name].skill)
	
	get_tree().call_group("selectSkillPrompt", "clear")
	get_tree().call_group("manager", "add_level")
	get_tree().call_group("manager", "clear")

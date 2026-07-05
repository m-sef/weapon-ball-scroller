class_name Weapon
extends Node2D

@onready var parent : Ball = get_parent()


func _ready() -> void:
	add_to_group("Weapon")


func _process(delta : float) -> void:
	if (parent.is_stunned):
		return
	
	rotate(parent.spin_speed * delta)


func _on_hit_box_area_entered(area : Area2D) -> void:
	parent.spin_speed *= -1
	$ParrySound.play()
	
	parent.activate_skill("onParry")


func _on_hit_box_body_entered(body : Node2D) -> void:
	if (body.is_in_group("Ball") and (body != parent)):
		body.hurt(parent.damage)
		parent.activate_skill("onHit")

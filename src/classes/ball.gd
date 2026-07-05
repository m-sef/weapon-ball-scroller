class_name Ball
extends RigidBody2D

var max_hit_points : float = 0.0
var hit_points : float = max_hit_points
var damage : float = 1.0
var spin_speed : float = 5.0
var is_stunned : bool = false
var initial_velocity : Vector2 = Vector2.RIGHT.rotated(randf() * TAU) * 400.0
var stored_velocity : Vector2 = get_linear_velocity()
var weapon_size : float
var color : Color = Color.RED
@onready var previous_position : Vector2 = get_global_position()

func _ready() -> void:
	add_to_group("Ball")
	
	call_deferred("activate_skill", "onSpawn")
	
	linear_velocity = initial_velocity
	
	#$Body.max_value = max_hit_points


func _process(delta) -> void:
	$Label.set_text(str(snapped(hit_points, 0.1)))
	#$Body.set_value(hit_points)
	#$Body.max_value = max_hit_points
	
	$OutlineMesh.set_instance_shader_parameter("previous_position", previous_position)
	$OutlineMesh.set_instance_shader_parameter("current_position", global_position)
	$BodyMesh.set_instance_shader_parameter("previous_position", previous_position)
	$BodyMesh.set_instance_shader_parameter("current_position", global_position)
	$BodyMesh.set_instance_shader_parameter("max_fill", max_hit_points)
	$BodyMesh.set_instance_shader_parameter("fill", hit_points)
	previous_position = global_position


func hurt(amount : float) -> void:
	hit_points -= amount
	if (hit_points <= 0):
		die()
		return
	
	$StunTimer.start()
	$HurtSound.play()
	
	hit_flash()
	
	contact_monitor = false
	sleeping = true
	freeze = true
	$CollisionShape2D.set_disabled(true)
	is_stunned = true
	stored_velocity = get_linear_velocity() * 1.1
	
	stored_velocity += Vector2.RIGHT.rotated(randf() * TAU) * 20.0
	
	activate_skill("onHurt")


func heal(amount : float) -> void:
	hit_points += amount
	hit_points = clampf(hit_points, 0.0, max_hit_points)
	
	#var tween : Tween = get_tree().create_tween()
	#tween.tween_property($Body, "scale", Vector2(1.1, 1.1), 0.08).set_trans(Tween.TRANS_SINE)
	#tween.tween_property($Body, "scale", Vector2.ONE, 0.08).set_trans(Tween.TRANS_SINE)


func set_hit_points(amount : float) -> void:
	hit_points = amount
	hit_points = clampf(hit_points, 0.0, max_hit_points)


func scale_weapon(amount : float) -> void:
	for child in get_children():
		if child.is_in_group("Weapon"):
			child.scale += Vector2.ONE * amount


func hit_flash() -> void:
	#var tween : Tween = get_tree().create_tween()
	#tween.tween_property($Body, "modulate", Color.WHITE, 0.08).set_trans(Tween.TRANS_SINE)
	#tween.tween_property($Body, "modulate", color, 0.08).set_trans(Tween.TRANS_SINE)
	pass


func _integrate_forces(state : PhysicsDirectBodyState2D) -> void:
	if is_stunned:
		state.linear_velocity = Vector2.ZERO
		return


func _on_stun_timer_timeout():
	contact_monitor = true
	sleeping = false
	freeze = false
	$CollisionShape2D.set_disabled(false)
	is_stunned = false
	set_linear_velocity(stored_velocity)


func _on_body_entered(body : Node) -> void:
	$CollideSound.play()
	$CollideSound.pitch_scale = randf_range(0.99, 1.01)
	
	linear_velocity.y -= 20.0
	
	match body.name:
		"BottomBoundary":
			activate_skill("onBottomBoundaryHit")
		"TopBoundary":
			activate_skill("onTopBoundaryHit")
		"RightBoundary":
			activate_skill("onRightBoundaryHit")
		"LeftBoundary":
			activate_skill("onLeftBoundaryHit")


func activate_skill(trigger : String) -> void:
	for child in get_children():
		if child.is_in_group(trigger):
			child.effect()


func die() -> void:
	queue_free()

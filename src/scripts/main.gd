extends Control

@onready var scroll_container : ScrollContainer = $Scroll
@onready var vbox : VBoxContainer = $Scroll/VBox
@onready var snap_timer : Timer = $SnapTimer


func _ready() -> void:
	add_to_group("manager")


func _input(event : InputEvent) -> void:
	if (event is InputEventMouseButton or event is InputEventPanGesture or event is InputEventScreenDrag):
		snap_timer.start()


func _on_snap_timer_timeout() -> void:
	var scroll_y : float = scroll_container.scroll_vertical
	var container_height : float = scroll_container.size.y
	var nearest : float = round(scroll_y / container_height)
	var target_y : float = nearest * container_height
	
	var max_scroll : float = scroll_container.get_v_scroll_bar().max_value
	target_y = clamp(target_y, 0, max_scroll)
	
	var tween : Tween = create_tween()
	tween.tween_property(
		scroll_container,
		"scroll_vertical",
		target_y,
		0.3).set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_OUT)


func add_level() -> void:
	var new_level = preload("res://scenes/sub_viewport.tscn").instantiate()
	$Scroll/VBox.add_child(new_level)


func add_upgrade() -> void:
	var new_select_skill_prompt = preload("res://scenes/select_upgrade.tscn").instantiate()
	$Scroll/VBox.add_child(new_select_skill_prompt)


func add_credits() -> void:
	var credits = preload("res://scenes/credits.tscn").instantiate()
	$Scroll/VBox.add_child(credits)
	
	var loop = preload("res://scenes/loop.tscn").instantiate()
	$Scroll/VBox.add_child(loop)


func clear() -> void:
	var vbox = $Scroll/VBox
	var excess = vbox.get_child_count() - 2
	for i in range(excess):
		var child = vbox.get_child(0)
		vbox.remove_child(child)
		child.queue_free()
	$Scroll.scroll_vertical = 0.0


func loop() -> void:
	$Scroll/VBox.add_child(
		preload("res://scenes/select_class.tscn").instantiate())
	$Scroll/VBox.add_child(
		preload("res://scenes/sub_viewport.tscn").instantiate())

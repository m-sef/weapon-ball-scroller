extends SubViewportContainer

@onready var level : Node2D = $SubViewport/Level
@onready var scroll_container : ScrollContainer = get_parent().get_parent()


func _ready() -> void:
	level.process_mode = Node.PROCESS_MODE_DISABLED


func _on_visible_on_screen_notifier_screen_entered() -> void:
	print(self, " on screen")
	
	level.unfreeze()


func _on_visible_on_screen_notifier_screen_exited() -> void:
	level.freeze()

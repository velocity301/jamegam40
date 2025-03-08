extends Area2D

signal collected  # Signal emitted when picked up

@onready var popups: Control = $/root/Game/Popups

@export var popup_window_scene: PackedScene  # Reference to popup window scene, set in the inspector
var PopupScene = preload("res://src/user_interfaces/popups/popup_1.tscn")

func _ready():
	connect("body_entered", _on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):  
		#collected.emit()  # Notify that it was picked up
		spawn_popup_window(position)
		queue_free()  # Remove the pickup

func spawn_popup_window(position):
	var viewport_size = Vector2(1920, 1080)
	
	# Ensure the popup is at least 400px from the right and 300px from the bottom
	var max_x = viewport_size.x - 400
	var max_y = viewport_size.y - 300

	# Clamp the position so it doesn't go too close to the right/bottom
	position.x = min(position.x, max_x)
	position.y = min(position.y, max_y)

	# Instantiate the popup scene
	var popup_instance = PopupScene.instantiate()
	popup_instance.position = position

	# Add the popup to the UI node
	popups.add_child(popup_instance)

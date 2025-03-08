extends Area2D

signal collected  # Signal emitted when picked up

@onready var popups: Control = $/root/Game/Popups

@export var popup_window_scene: PackedScene  # Reference to popup window scene, set in the inspector
var PopupScene = preload("res://src/user_interfaces/popups/popup_1.tscn")
var countdown_timer: Timer
var timer_duration = Global.default_popup_time

func _ready():
	connect("body_entered", _on_body_entered)
	start_countdown_timer()

func _process(delta: float) -> void:
	pass

func _on_body_entered(body):
	if body.is_in_group("player"):  
		#collected.emit()  # Notify that it was picked up
		spawn_popup_window(position, countdown_timer.time_left)
		queue_free()  # Remove the pickup

func spawn_popup_window(position, time_remaining):
	var viewport_size = Vector2(1920, 1080)
	
	# Ensure the popup is at least 400px from the right and 300px from the bottom
	var max_x = viewport_size.x - 400
	var max_y = viewport_size.y - 300

	# Clamp the position so it doesn't go too close to the right/bottom
	position.x = min(position.x, max_x)
	position.y = min(position.y, max_y)
	
	# Instantiate the popup scene
	var popup_instance = PopupScene.instantiate()
	popup_instance.time_remaining = time_remaining
	popup_instance.position = position

	# Add the popup to the UI node
	popups.add_child(popup_instance)

func start_countdown_timer():
	countdown_timer = Timer.new()
	countdown_timer.wait_time = Global.default_popup_time / Global.game_speed  # Set timer to start at a time proportional to the gamespeed increase
	countdown_timer.one_shot = false  # Set it to repeat
	countdown_timer.autostart = true  # Start the timer automatically
	add_child(countdown_timer)  # Add the timer as a child node
	countdown_timer.connect("timeout", _on_timer_timeout)
func _on_timer_timeout():
	Global.lives -= 1

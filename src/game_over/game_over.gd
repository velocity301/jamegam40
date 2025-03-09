extends Node2D

@export var main_menu_scene: PackedScene  # Assign your Main Menu scene in the Inspector
@onready var score: Label = $Score

var input_enabled = false  # Track if input is allowed

func _ready():
	# Create a timer to delay input
	var input_timer = Timer.new()
	input_timer.wait_time = 5.0  # Set delay to 5 seconds
	input_timer.one_shot = true  # Only run once
	input_timer.timeout.connect(_enable_input)  # Connect timeout signal
	add_child(input_timer)  # Add the timer as a child node
	input_timer.start()  # Start the timer
	score.text = str(Global.score)

func _enable_input():
	input_enabled = true  # Allow input after the timer runs out

func _input(event):
	if input_enabled and event is InputEventKey and event.pressed:
		go_to_main_menu()

func go_to_main_menu():
	if main_menu_scene:
		get_tree().change_scene_to_packed(main_menu_scene)

func _on_exit_button_pressed():
	get_tree().quit()  # Quit the game

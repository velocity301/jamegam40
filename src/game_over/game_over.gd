extends Node2D

@export var main_menu_scene: PackedScene  # Assign your Main Menu scene in the Inspector
@onready var score: Label = $Score
@onready var countdown = $Countdown

var input_enabled = false  # Track if input is allowed
@onready var audio_player_1 = AudioStreamPlayer.new()  # Create the first audio player node
@onready var audio_player_2 = AudioStreamPlayer.new()  # Create the second audio player node
var sound_1: AudioStream  # Declare variable for the first sound
var sound_2: AudioStream  # Declare variable for the second sound
var input_timer: Timer

func _ready():
	# Create a timer to delay input
	input_timer = Timer.new()
	input_timer.wait_time = 5.0  # Set delay to 5 seconds
	input_timer.one_shot = true  # Only run once
	input_timer.timeout.connect(_enable_input)  # Connect timeout signal
	add_child(input_timer)  # Add the timer as a child node
	input_timer.start()  # Start the timer
	score.text = str(Global.score)

	# Load the first sound from the file path
	var sound_1_filepath = "res://assets/game_scene/sounds/game over.mp3"  # Path to your first sound
	sound_1 = load(sound_1_filepath)  # Load the first sound file

	# Load the second sound from the file path
	var sound_2_filepath = "res://assets/game_scene/sounds/BSOD.wav"  # Path to your second sound
	sound_2 = load(sound_2_filepath)  # Load the second sound file

	# Set the sounds and play them
	audio_player_1.stream = sound_1  # Set the first sound to be played
	add_child(audio_player_1)  # Add the first audio player to the node tree
	audio_player_1.play()  # Play the first sound

	audio_player_2.stream = sound_2  # Set the second sound to be played
	add_child(audio_player_2)  # Add the second audio player to the node tree
	audio_player_2.play()  # Play the second sound when the scene is ready
	
func _process(delta: float) -> void:
	update_countdown_timer()

func update_countdown_timer():
	countdown.text = "in " + str(int(input_timer.time_left))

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

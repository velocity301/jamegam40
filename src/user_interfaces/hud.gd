extends Control
signal lost_life

@onready var player: CharacterBody2D = $"../Player"

@onready var hearts = [
	$HBoxContainer/Heart1,
	$HBoxContainer/Heart2,
	$HBoxContainer/Heart3
]
@onready var score = $HBoxContainer2/ScoreNumber
@onready var previous_hearts = 3
@onready var life_lost_sound = preload("res://assets/game_scene/sounds/lost_life.mp3")  # Preload the sound file

@onready var audio_player = AudioStreamPlayer.new()  # Create an AudioStreamPlayer instance

func _ready():
	update_hearts_display()
	add_child(audio_player)  # Add the audio player to the scene

	# Connect the 'lost_life' signal to play the sound
	connect("lost_life",_on_lost_life)

func _process(delta: float) -> void:
	if Global.lives < previous_hearts: 
		lost_life.emit()  # Emit signal when the player loses a life
		previous_hearts -= 1
	update_hearts_display()
	update_score_display()

func update_hearts_display():
	for i in range(hearts.size()):
		hearts[i].visible = i < Global.lives

func update_score_display():
	score.text = str(Global.score)

# Signal handler to play the sound when the player loses a life
func _on_lost_life():
	audio_player.stream = life_lost_sound  # Set the audio player's stream to the lost life sound
	audio_player.play()  # Play the sound
	player.flash_red()

extends AudioStreamPlayer
@onready var pickup_sound = preload("res://assets/game_scene/sounds/pickup.mp3")
@onready var popup_clear_sound = preload("res://assets/game_scene/sounds/popup_clear.mp3")
@onready var speed_up_sound = preload("res://assets/game_scene/sounds/speed_up.mp3")
@onready var startup_sound = preload("res://assets/game_scene/sounds/MrMalware/Mr Malware Start Sound.mp3")
@onready var background_music = preload("res://assets/game_scene/sounds/joshuaempyre__arcade-music-loop.wav")

func _ready():
	self.stream = startup_sound
	self.play()
	

# Function in SoundBus to play the sound
func _on_pickup_collected():
	self.stream = pickup_sound  # Set the sound to play
	self.play()  # Play the sound

func _on_popup_clear():
	self.stream = popup_clear_sound
	self.play()
	
func _on_speed_up():
	self.stream = speed_up_sound
	self.play()

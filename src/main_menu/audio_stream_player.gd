extends AudioStreamPlayer
@onready var title_sound = preload("res://assets/game_scene/sounds/Title Sound.mp3")

func _ready() -> void:
	self.stream = title_sound  # Set the sound to play
	self.play()  # Play the sound

extends AudioStreamPlayer

@onready var background_music = preload("res://assets/game_scene/sounds/joshuaempyre__arcade-music-loop.wav")

func _ready():
	self.stream = background_music
	self.stream.loop = true
	self.play()

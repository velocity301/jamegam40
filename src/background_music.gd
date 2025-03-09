extends AudioStreamPlayer

@onready var background_music = preload("res://assets/game_scene/sounds/joshuaempyre__arcade-music-loop.wav")
@onready var timer = Timer.new()

func _ready():
	self.stream = background_music
	self.play()
	self.finished.connect(_on_music_finished)
	
	# Set up the timer
	timer.wait_time = 2.0
	timer.timeout.connect(_on_timer_timeout)
	timer.autostart = true
	timer.one_shot = false
	add_child(timer)

func _on_timer_timeout():
	self.pitch_scale = Global.game_speed

func _on_music_finished():
	self.play()

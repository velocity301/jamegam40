extends Node2D

@onready var game_speed_timer = $SpeedTimer



func _ready():
	game_speed_timer.connect("timeout", _increase_game_speed)

func _increase_game_speed():
	Global.increase_game_speed() # Increase speed globally
	print("GAME SPEED", Global.game_speed)  

func _on_player_scored(points):
	Global.add_score(points)  # Add score globally

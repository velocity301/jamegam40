extends Node

@export var game_speed_scale: float = 5
@export var lives: int = 3
@export var default_popup_time: float = 1500 #seconds REVERT TO 15
@export var games_until_speed_increase_default: int = 3

var game_speed: float = 1.0  # Initial game speed multiplier
var score: int = 0  # Global score
var combo_multiplier = 1
var games_until_speed_increase: int = 3

func increase_game_speed():
	game_speed += game_speed_scale/100  # Increase speed by X%
	print("Game speed increased to: ", game_speed)

func add_score(points: int):
	score += points
	print("Score: ", score)

func set_combo_multiplier(multiplier: int):
	combo_multiplier = multiplier

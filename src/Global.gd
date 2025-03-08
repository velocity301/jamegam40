extends Node

var game_speed: float = 1.0  # Initial game speed multiplier
@export var game_speed_scale: float = 2
var score: int = 0  # Global score
var combo_multiplier = 1
var health = 3

func increase_game_speed():
	game_speed += game_speed_scale/100  # Increase speed by X%
	print("Game speed increased to: ", game_speed)

func add_score(points: int):
	score += points
	print("Score: ", score)

func set_combo_multiplier(multiplier: int):
	combo_multiplier = multiplier

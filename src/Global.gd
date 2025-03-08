extends Node

var game_speed: float = 1.0  # Initial game speed multiplier
var score: int = 0  # Global score
var combo_multiplier = 1

func increase_game_speed():
	game_speed *= 1.05  # Increase speed by 5%
	print("Game speed increased to: ", game_speed)

func add_score(points: int):
	score += points
	print("Score: ", score)

func set_combo_multiplier(multiplier: int):
	combo_multiplier = multiplier

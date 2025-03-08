extends Button

func _ready():
	connect("pressed", _on_start_button_pressed)

func _on_start_button_pressed():
	# Replace "res://path_to_your_game_scene.tscn" with the actual path to your main game scene
	get_tree().change_scene_to_file("res://src/game.tscn")

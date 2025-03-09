extends TextureButton

func _ready():
	connect("pressed", _on_main_menu_button_pressed)

func _on_main_menu_button_pressed():
	#set global values to default
	Global.games_until_speed_increase = Global.games_until_speed_increase_default
	Global.lives = Global.max_lives
	Global.game_speed = 1.0  # Initial game speed multiplier
	Global.score = 0  # Global score
	# Replace "res://path_to_your_game_scene.tscn" with the actual path to your main game scene
	get_tree().change_scene_to_file("res://src/main_menu/main_menu.tscn")

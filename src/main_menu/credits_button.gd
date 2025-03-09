extends TextureButton

func _ready():
	connect("pressed", _on_credits_button_pressed)

func _on_credits_button_pressed():
	#set global values to default
	# Replace "res://path_to_your_game_scene.tscn" with the actual path to your main game scene
	get_tree().change_scene_to_file("res://src/credits/credits.tscn")

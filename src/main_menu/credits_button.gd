extends TextureButton
@onready var credits_scene = preload("res://src/credits/credits.tscn")


func _ready():
	connect("pressed", _on_credits_button_pressed)

func _on_credits_button_pressed():
	#set global values to default
	# Replace "res://path_to_your_game_scene.tscn" with the actual path to your main game scene
	var credits_window = credits_scene.instantiate()
	credits_window.position = Vector2(742,724)
	get_tree().current_scene.add_child(credits_window)

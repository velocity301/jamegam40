extends TextureButton
@onready var ins_scene = preload("res://src/instructions/instructions.tscn")

func _ready():
	connect("pressed", _on_ins_button_pressed)

func _on_ins_button_pressed():
	#set global values to default
	# Replace "res://path_to_your_game_scene.tscn" with the actual path to your main game scene
	var ins_window = ins_scene.instantiate()
	ins_window.position = Vector2(970,704)
	get_tree().current_scene.add_child(ins_window)

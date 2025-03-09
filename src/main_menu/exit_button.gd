extends TextureButton

func _ready():
	connect("pressed", _on_exit_button_pressed)

func _on_exit_button_pressed():
	#Quit game
	get_tree().quit()

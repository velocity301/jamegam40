extends Panel

@onready var title_bar = $TitleBar/TitleBarText

func _ready():
	$TitleBar/Close.connect("pressed", _on_close_button_pressed)
	
func _on_close_button_pressed():
	queue_free()

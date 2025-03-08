extends TextureButton

@onready var popup_menu = $"../CaptchaSecondDigit"
var selected_id = -1

func _ready():
	#dropdown items
	popup_menu.add_item("0", 1)
	popup_menu.add_item("1", 2)
	popup_menu.add_item("2", 3)
	popup_menu.add_item("3", 4)
	popup_menu.add_item("4", 5)
	popup_menu.add_item("5", 6)
	popup_menu.add_item("6", 7)
	popup_menu.add_item("7", 8)
	popup_menu.add_item("8", 9)
	popup_menu.add_item("9", 10)
	
	popup_menu.id_pressed.connect(_on_item_selected)

func _on_item_selected():
	## Not sure how to code this

func _on_pressed():
	# Show the menu at the button's position
	popup_menu.popup(Rect2(global_position + Vector2(0, size.y), Vector2(150, 100)))

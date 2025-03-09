extends VBoxContainer

@onready var scroll_container = $"../ScrollTextVbox/PopupScrollContainer"
@onready var scroll_up = $UpArrow
@onready var scroll_down = $DownArrow
@onready var handle = $ScrollbarHandle
@onready var scroll_text_vbox = $"../ScrollTextVbox"
@onready var ok_button = $"../../Button Container/OKButton"
@onready var ok_button_text = $"../../Button Container/OKButton/OKButtonText"
var scroll_speed = 160 *  Global.game_speed  # How much to scroll per button press
var min_handle_y # Minimum Y position for the handle
var max_handle_y # Maximum Y position for the handle
var normal_texture = preload("res://assets/user_interfaces/Windows98like_rectangle_unpressed.png")


func _ready():
	# Connect button presses to scrolling
	scroll_up.pressed.connect(_on_scroll_up)
	scroll_down.pressed.connect(_on_scroll_down)
	
	# Connect scrollbar movement to handle movement
	scroll_container.get_v_scroll_bar().value_changed.connect(_update_handle_position)

	# Calculate initial scroll limits
	await get_tree().process_frame
	_update_scroll_limits()
	_update_handle_position()

func _update_scroll_limits():
	min_handle_y = scroll_up.position.y + scroll_up.size.y
	max_handle_y = scroll_down.position.y - handle.size.y
	print(max_handle_y)
func _on_scroll_up():
	"""Scrolls up when the up button is clicked."""
	scroll_container.set_v_scroll(scroll_container.get_v_scroll() - scroll_speed)

func _on_scroll_down():
	"""Scrolls down when the down button is clicked."""
	scroll_container.set_v_scroll(scroll_container.get_v_scroll() + scroll_speed)

func _update_handle_position(value = 0):
	"""Moves the scrollbar handle based on the ScrollContainer’s scroll position."""
	var scrollbar = scroll_container.get_v_scroll_bar()
	var min_scroll = scrollbar.min_value
	var max_scroll = scrollbar.max_value - scroll_text_vbox.size.y

	# Use remap to convert the scrollbar value to the handle's y position
	var handle_y = remap(scrollbar.value, min_scroll, max_scroll, min_handle_y, max_handle_y)

	# Clamp the handle's y position to ensure it stays within the bounds
	handle_y = clamp(handle_y, min_handle_y, max_handle_y)

	# Update the handle's position
	handle.position.y = handle_y
	if handle_y >= max_handle_y:
		ok_button.mouse_filter = MOUSE_FILTER_STOP
		ok_button.texture_normal = normal_texture
		ok_button_text.add_theme_color_override("default_color", Color(0, 0, 0))

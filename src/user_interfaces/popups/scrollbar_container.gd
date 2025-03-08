extends VBoxContainer

@onready var scroll_container = $"../ScrollTextVbox/PopupScrollContainer"
@onready var scroll_up = $UpArrow
@onready var scroll_down = $DownArrow
@onready var handle = $ScrollbarHandle

var scroll_speed = 20  # How much to scroll per button press
var min_handle_y = 0   # Minimum Y position for the handle
var max_handle_y = 0   # Maximum Y position for the handle

func _ready():
	# Connect button presses to scrolling
	scroll_up.pressed.connect(_on_scroll_up)
	scroll_down.pressed.connect(_on_scroll_down)
	
	# Connect scrollbar movement to handle movement
	scroll_container.get_v_scroll_bar().value_changed.connect(_update_handle_position)

	# Calculate initial scroll limits
	_update_scroll_limits()
	_update_handle_position()

func _update_scroll_limits():
	"""Calculate min and max Y positions for the handle based on button positions."""
	min_handle_y = scroll_down.position.y + scroll_up.size.y  # Below the up button
	max_handle_y = scroll_up.position.y - handle.size.y   # Above the down button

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
	var max_scroll = scrollbar.max_value
	var scroll_range = max_scroll - min_scroll

	if scroll_range > 0:
		var scroll_percent = 1.0 - ((scrollbar.value - min_scroll) / scroll_range)
		handle.position.y = lerp(min_handle_y, max_handle_y, scroll_percent)

func _input(event):
	"""Prevents dragging the scrollbar handle."""
	if event is InputEventMouseButton and event.pressed:
		if handle.get_rect().has_point(handle.get_global_mouse_position() - handle.global_position):
			get_viewport().set_input_as_handled()  # Prevents dragging behavior

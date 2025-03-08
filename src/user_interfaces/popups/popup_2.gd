extends Panel

@onready var popup_2_scroll:Node = $PopupVbox/ScrollBoxandBarContainer/ScrollbarContainer

var is_dragging = false
var drag_offset = Vector2()
var saved_position = self.position
var saved_size: Vector2
var time_remaining: float
var countdown_timer: Timer
#var is_maximized: bool = false

func _ready():
	# Connect the buttons to their respective functions
	$TitleBar/Close.connect("pressed", _on_close_button_pressed)
	$"PopupVbox/Button Container/DeclineButton".connect("pressed", _on_decline_button_pressed)
	$"PopupVbox/Button Container/OKButton".connect("pressed", _on_ok_button_pressed)
	# $TitleBar/Maximize.connect("pressed",_on_maximize_button_pressed)
	# $TitleBar/Minimize.connect("pressed",_on_minimize_button_pressed)
	# $OKButton.connect("pressed", _on_ok_button_pressed)
	# $TitleBar.connect("gui_input", _on_title_bar_gui_input)
	
	start_countdown_timer(time_remaining)
	$"PopupVbox/Button Container/OKButton".mouse_filter = MOUSE_FILTER_IGNORE

func start_countdown_timer(time_remaining):
	countdown_timer = Timer.new()
	countdown_timer.wait_time = time_remaining  # Set timer to tick every second
	countdown_timer.one_shot = false  # Set it to repeat
	countdown_timer.autostart = true  # Start the timer automatically
	add_child(countdown_timer)  # Add the timer as a child node
	countdown_timer.connect("timeout", _on_timer_timeout)
	
func _on_close_button_pressed():
	Global.lives -= 1 # Subtract health and close the window
	queue_free()

func _on_decline_button_pressed():
	Global.lives -= 1 # Subtract health and close the window
	queue_free()

#func _on_maximize_button_pressed():
	#if is_maximized:
		## If already maximized, restore to the saved size and position
		#size = saved_size
		#position = saved_position
	#else:
		## If not maximized, save the current size and position
		#saved_size = size
		#saved_position = position
		## Maximize the window
		#size = Vector2(1920, 1080)  # Use your screen size or desired maximized size
		#position = Vector2.ZERO  # Move to the top-left corner (or adjust as needed)
	#
	## Toggle the maximized state
	#is_maximized = !is_maximized

#func _on_minimize_button_pressed():
	# Minimize the window (hide it)
	#visible = false

#func _on_title_bar_gui_input(event: InputEvent):
	#if event is InputEventMouseButton:
		#if event.button_index == MOUSE_BUTTON_LEFT:
			## Start or stop dragging
			#is_dragging = event.pressed
			#if is_dragging:
				## Calculate the offset between the mouse position and the window position
				#drag_offset = get_global_mouse_position() - global_position
	#elif event is InputEventMouseMotion and is_dragging:
		## Move the window while dragging
		#global_position = get_global_mouse_position() - drag_offset

func _on_timer_timeout():
	Global.lives -= 1
	queue_free()

func _on_ok_button_pressed():
	game_completed()
	
func game_completed():
	Global.add_score(1000*Global.game_speed*Global.combo_multiplier) # Close the window when OK is pressed
	if Global.games_until_speed_increase == 0:
		Global.increase_game_speed()
		Global.games_until_speed_increase = Global.games_until_speed_increase_default
	else:
		Global.games_until_speed_increase -= 1
	queue_free()

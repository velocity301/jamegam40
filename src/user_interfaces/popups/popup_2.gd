extends Panel

signal popup_clear
signal speed_up

@onready var popup_2_scroll:Node = $PopupVbox/ScrollBoxandBarContainer/ScrollbarContainer

var is_dragging = false
var drag_offset = Vector2()
var saved_position = self.position
var saved_size: Vector2
var time_remaining: float
var countdown_timer: Timer
@onready var title_bar = $TitleBar/TitleBarText
#var is_maximized: bool = false

func _ready():
	# Connect the buttons to their respective functions
	$TitleBar/Close.connect("pressed", _on_close_button_pressed)
	$"PopupVbox/Button Container/DeclineButton".connect("pressed", _on_decline_button_pressed)
	$"PopupVbox/Button Container/OKButton".connect("pressed", _on_ok_button_pressed)
	start_countdown_timer(time_remaining)
	$"PopupVbox/Button Container/OKButton".mouse_filter = MOUSE_FILTER_IGNORE

func _process(delta: float) -> void:
	update_title_timer()

func start_countdown_timer(time_remaining):
	countdown_timer = Timer.new()
	countdown_timer.wait_time = time_remaining  # Set timer to tick every second
	countdown_timer.one_shot = false  # Set it to repeat
	countdown_timer.autostart = true  # Start the timer automatically
	add_child(countdown_timer)  # Add the timer as a child node
	countdown_timer.connect("timeout", _on_timer_timeout)

func update_title_timer():
	title_bar.text = "(" + str(int(countdown_timer.time_left)) + ") " + "Terms of Service"
	
func _on_close_button_pressed():
	Global.lives -= 1 # Subtract health and close the window
	queue_free()

func _on_decline_button_pressed():
	Global.lives -= 1 # Subtract health and close the window
	queue_free()

func _on_timer_timeout():
	Global.lives -= 1
	queue_free()

func _on_ok_button_pressed():
	game_completed()
	
func game_completed():
	popup_clear.emit()
	Global.add_score(1000*Global.game_speed*Global.combo_multiplier) # Close the window when OK is pressed
	if Global.games_until_speed_increase == 0:
		Global.increase_game_speed()
		Global.games_until_speed_increase = Global.games_until_speed_increase_default
		speed_up.emit()
	else:
		Global.games_until_speed_increase -= 1
	queue_free()

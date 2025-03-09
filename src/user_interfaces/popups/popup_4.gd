extends Panel

var is_dragging = false
var drag_offset = Vector2()
var saved_position = self.position
var saved_size: Vector2
var time_remaining: float
var countdown_timer: Timer
var rand_infected: int
var sel_infected: int
var selected_texture
signal popup_clear
signal speed_up

@onready var title_bar = $TitleBar/TitleBarText
@onready var files_texture = preload("res://assets/user_interfaces/Folder_Icon.png")
@onready var comp_texture = preload("res://assets/user_interfaces/MyComputer_Icon.png")
@onready var prog_texture = preload("res://assets/user_interfaces/FloppyDisk_Icon.png")
@onready var infected_texrect = $PopupContainer/PromptContainer/PromptIconContainer/InfectedSystem

func _ready():
	print(time_remaining)
	# Connect the buttons to their respective functions
	$TitleBar/Close.connect("pressed", _on_close_button_pressed)
	$PopupContainer/ButtonsContainer/Files/FilesButton.connect("pressed", _on_files_button_pressed)
	$PopupContainer/ButtonsContainer/Computer/ComputerButton.connect("pressed", _on_comp_button_pressed)
	$PopupContainer/ButtonsContainer/Programs/ProgramsButton.connect("pressed", _on_prog_button_pressed)
	
	_set_infected_part()
	start_countdown_timer(time_remaining)
	
func _process(delta: float) -> void:
	update_title_timer()
	
func _set_infected_part():
	rand_infected = randi_range(1,3)
	if (rand_infected == 1):
		selected_texture = files_texture
	elif (rand_infected == 2):
		selected_texture = comp_texture
	else:
		selected_texture = prog_texture
	print("Randomly Selected:", rand_infected, " | Texture:", selected_texture)  # Debugging
	
	infected_texrect.texture = selected_texture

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

func _on_timer_timeout():
	Global.lives -= 1
	queue_free()

func update_title_timer():
	title_bar.text = "(" + str(int(countdown_timer.time_left)) + ") " + "🛑 WARNING! VIRUS DETECTED! 🛑"

func _on_files_button_pressed():
	if (rand_infected == 1):
		game_completed()
	else:
		Global.lives -= 1
		queue_free()

func _on_comp_button_pressed():
	if (rand_infected == 2):
		game_completed()
	else:
		Global.lives -= 1
		queue_free()
		
func _on_prog_button_pressed():
	if (rand_infected == 3):
		game_completed()
	else:
		Global.lives -= 1
		queue_free()
		
func game_completed():
	popup_clear.emit()
	Global.add_score(1000*Global.game_speed*Global.combo_multiplier)# Close the window when OK is pressed
	if Global.games_until_speed_increase == 0:
		Global.increase_game_speed()
		Global.games_until_speed_increase = Global.games_until_speed_increase_default
		speed_up.emit()
	else:
		Global.games_until_speed_increase -= 1
	queue_free()

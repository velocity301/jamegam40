extends CharacterBody2D

@export var speed: float = 700.0
@onready var sprite = $AnimatedSprite2D
@onready var flash_timer = Timer.new()  # Create a Timer for flashing effect
@onready var total_flash_timer = Timer.new()  # Timer for controlling total flash duration (1 second)
var original_color : Color  # Store the original color of the sprite

func _ready() -> void:
	add_child(flash_timer)  # Add the flash timer to the node tree
	add_child(total_flash_timer)  # Add the total flash timer to the node tree
	
	flash_timer.wait_time = 0.1  # Set the interval for flashing (0.1 seconds)
	flash_timer.one_shot = false  # Timer will repeat
	flash_timer.connect("timeout", _on_flash_timeout)  # Connect the timeout signal to toggle color

	total_flash_timer.wait_time = 1.0  # Set the total flash time to 1 second
	total_flash_timer.one_shot = true  # Timer will only run once
	total_flash_timer.connect("timeout", _on_flash_end)  # Connect the timeout signal to stop flashing

	original_color = sprite.modulate  # Store the original color of the sprite

func _process(delta: float) -> void:
	var direction := Vector2.ZERO
	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	if direction.length() > 0:
		direction = direction.normalized()
		update_sprite_animation(direction)  # Update sprite animation
	update_sprite_animation(direction)
	velocity = direction * speed * Global.game_speed
	move_and_slide()
	# Clamp the position to stay within 1920x1080
	position.x = clamp(position.x, 16, 1904)
	position.y = clamp(position.y, 168, 1048)

func update_sprite_animation(direction: Vector2):
	if direction.x > 0:
		sprite.flip_h = false
		sprite.play("walk_right")
	elif direction.x < 0:
		sprite.flip_h = true
		sprite.play("walk_left")
	elif direction.y > 0:
		sprite.play("walk_down")
	elif direction.y < 0:
		sprite.play("walk_up")
	else:
		sprite.play("idle")  # Default idle animation

func add_score():
	Global.score += 1000 # combo multiplier
	print("Score: ", Global.score)  # Replace with UI update

# Function to start the flashing effect
func flash_red():
	sprite.modulate = Color(1, 0, 0)  # Set the color to red
	flash_timer.start()  # Start the flashing timer
	total_flash_timer.start()  # Start the total flash timer for 1 second

# Function called when the flash timer finishes one interval (0.1 seconds)
func _on_flash_timeout():
	# Toggle the color between red and original every 0.1 seconds
	if sprite.modulate == Color(1, 0, 0):
		sprite.modulate = original_color  # Change to original color
	else:
		sprite.modulate = Color(1, 0, 0)  # Change to red

# Function to stop the flashing effect after 1 second
func _on_flash_end():
	flash_timer.stop()  # Stop the flashing timer
	sprite.modulate = original_color  # Restore the original color

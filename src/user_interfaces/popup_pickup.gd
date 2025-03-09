extends Area2D

const POPUP_BASE_PATH = "res://src/user_interfaces/popups/popup_"

signal pickup_sound  # Signal emitted when picked up
signal collected
signal popup_clear
signal speed_up
@onready var sprite: Sprite2D = $Sprite2D  # Adjust if necessary
var flash_timer: Timer
var is_flashing: bool = false
@onready var turret: AnimatedSprite2D =  $/root/Game/AdSpawner/Turret
@onready var popups: Control = $/root/Game/Popups
@onready var tween = get_tree().create_tween()
@onready var explosion = preload("res://src/actors/explosion.tscn")
@export var popup_window_scene: PackedScene  # Reference to popup window scene, set in the inspector
var PopupScene = preload("res://src/user_interfaces/popups/popup_2.tscn")
var countdown_timer: Timer
var timer_duration = Global.default_popup_time

func _ready():
	connect("body_entered", _on_body_entered)
	var target_position = Vector2(randf_range(0, 1900)-957, randf_range(168, 1060)-61)
	turret.look_at(target_position+Vector2(957, 61))
	turret.rotation -= deg_to_rad(90)
	start_countdown_timer()
	move_to_target(target_position)
	# Create and configure the flash timer
	flash_timer = Timer.new()
	flash_timer.wait_time = 0.1  # Flash every 0.1 seconds
	flash_timer.one_shot = false  # Repeat
	flash_timer.connect("timeout", _on_flash_timer_timeout)
	add_child(flash_timer)

func _process(delta: float) -> void:
	if countdown_timer.time_left > Global.default_popup_time - 0.6:
		$CollisionShape2D.disabled = true
	if countdown_timer.time_left <= Global.default_popup_time - 0.6:
		$CollisionShape2D.disabled = false
	if countdown_timer.time_left < 5.0 and !is_flashing:
		start_flashing()

func start_flashing():
	if is_flashing:
		return  # Prevent multiple flashes at the same time

	is_flashing = true
	flash_timer.start()
	await get_tree().create_timer(3.0).timeout  # Flash for 3 seconds
	flash_timer.stop()
	sprite.modulate = Color.WHITE  # Reset color
	is_flashing = false
	
func _on_flash_timer_timeout():
	# Toggle between red and white
	if sprite.modulate == Color.WHITE:
		sprite.modulate = Color(1, 0, 0)  # Red
	else:
		sprite.modulate = Color.WHITE  # Default color
	
func _on_body_entered(body):
	if body.is_in_group("player"):
		pickup_sound.emit()
		#collected.emit()  # Notify that it was picked up
		spawn_popup_window(position+Vector2(957,61), countdown_timer.time_left)
		queue_free()  # Remove the pickup

func spawn_popup_window(position, time_remaining):
	var viewport_size = Vector2(1920, 1080)
	var popup_scene_paths = get_popup_scene_paths()
	var random_index = randi() % popup_scene_paths.size()
	var PopupScene = load(popup_scene_paths[random_index])
	# Instantiate the popup scene
	var popup_instance = PopupScene.instantiate()
	
	# Get the size of the popup
	var popup_size = popup_instance.get_size()  # Ensure the popup scene has a size defined

	# Calculate the maximum position based on the popup size
	var max_x = viewport_size.x - popup_size.x
	var max_y = viewport_size.y - popup_size.y

	# Clamp the position so it doesn't go too close to the right/bottom
	position.x = min(position.x, max_x)
	position.y = min(position.y, max_y)

	popup_instance.time_remaining = time_remaining
	popup_instance.position = position

	var sound_bus = get_tree().current_scene.get_node("SoundBus")  # Path to SoundBus node
	var speed_up_texture = get_tree().current_scene.get_node("Player/SpeedUpTexture")
	popup_instance.connect("popup_clear", sound_bus._on_popup_clear)
	popup_instance.connect("speed_up", sound_bus._on_speed_up)
	popup_instance.connect("speed_up", speed_up_texture._on_speed_up)
	# Add the popup to the UI node
	popups.add_child(popup_instance)

func get_popup_scene_paths() -> Array:
	var popup_scene_paths = []
	var index = 1  # Start with popup_1.tscn

	while true:
		var popup_path = POPUP_BASE_PATH + str(index) + ".tscn"
		if ResourceLoader.exists(popup_path):  # Check if the file exists
			popup_scene_paths.append(popup_path)
			index += 1
		else:
			break  # Stop when no more popup_X.tscn files are found

	return popup_scene_paths

func start_countdown_timer():
	countdown_timer = Timer.new()
	countdown_timer.wait_time = Global.default_popup_time # Set timer to start at a time proportional to the gamespeed increase
	countdown_timer.one_shot = false  # Set it to repeat
	countdown_timer.autostart = true  # Start the timer automatically
	add_child(countdown_timer)  # Add the timer as a child node
	countdown_timer.connect("timeout", _on_timer_timeout)

func _on_timer_timeout():
	Global.lives -= 1
	var explosion_instance = explosion.instantiate()
	explosion_instance.position = self.position  # Set explosion position to current node's position
	# Add explosion to the same parent to ensure it's visible
	get_parent().add_child(explosion_instance)
	queue_free()

func move_to_target(target_position: Vector2):
	tween.tween_property(self, "position", target_position, 1.0).set_trans(Tween.TRANS_LINEAR).set_ease(Tween.EASE_IN_OUT)

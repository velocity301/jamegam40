extends Node2D

@export var popup_pickup: PackedScene
@export var spawn_area: Vector2 = Vector2(800, 600)  # Adjust based on your screen size

func _ready():
	spawn_popup_pickup()  # Spawn one at the start
	var timer = Timer.new()
	add_child(timer)
	timer.wait_time = 2.0  # Spawns every 2 seconds
	timer.autostart = true
	timer.timeout.connect(spawn_popup_pickup)

func spawn_popup_pickup():
	var popup_pickup = popup_pickup.instantiate()
	popup_pickup.position = Vector2(randf_range(0, spawn_area.x), randf_range(0, spawn_area.y))
	
	# Connect signal to the player's score function
	popup_pickup.collected.connect(get_parent().get_node("Player").add_score)
	
	add_child(popup_pickup)

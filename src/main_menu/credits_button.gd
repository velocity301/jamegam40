extends TextureButton

@onready var credits_scene = preload("res://src/credits/credits.tscn")
var credits_node = null  # Store reference to the existing credits window

func _ready():
	connect("pressed", _on_credits_button_pressed)

func _on_credits_button_pressed():
	# Check if the credits window already exists
	if credits_node and is_instance_valid(credits_node):
		print("Credits window already open!")
		return  # Exit function without creating a new one
	
	# If it doesn't exist, create a new one
	credits_node = credits_scene.instantiate()
	credits_node.position = Vector2(642, 724)
	get_tree().current_scene.add_child(credits_node)

	# Ensure credits_node is updated properly
	print("Credits window created:", credits_node)

	# Connect a signal to remove reference when the window is closed
	credits_node.connect("tree_exited", _on_credits_closed)

func _on_credits_closed():
	credits_node = null  # Clear reference when the credits window is closed

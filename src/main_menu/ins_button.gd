extends TextureButton

@onready var ins_scene = preload("res://src/instructions/instructions.tscn")
var ins_node = null  # Store reference to the existing credits window

func _ready():
	connect("pressed", _on_ins_button_pressed)

func _on_ins_button_pressed():
	# Check if the credits window already exists
	if ins_node and is_instance_valid(ins_node):
		print("Instructions window already open!")
		return  # Exit function without creating a new one
	
	# If it doesn't exist, create a new one
	ins_node = ins_scene.instantiate()
	ins_node.position = Vector2(942, 524)
	get_tree().current_scene.add_child(ins_node)

	# Ensure credits_node is updated properly
	print("Credits window created:", ins_node)

	# Connect a signal to remove reference when the window is closed
	ins_node.connect("tree_exited", _on_ins_closed)

func _on_ins_closed():
	ins_node = null  # Clear reference when the credits window is closed

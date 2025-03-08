extends Area2D

signal collected  # Signal emitted when picked up

@export var popup_window_scene: PackedScene  # Assign this in the editor

func _ready():
	connect("body_entered", _on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("player"):  
		collected.emit()  # Notify that it was picked up
		queue_free()  # Remove the pickup
		var popup_window = popup_window_scene.instantiate()
		get_tree().current_scene.add_child(popup_window)  # Add to the main scene
		popup_window.confirmed.connect(body.add_score)  # Connect the OK button to score increase

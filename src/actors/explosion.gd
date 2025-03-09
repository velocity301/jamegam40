extends AnimatedSprite2D

signal explosion_ended  # Signal emitted when the explosion animation ends

func _ready() -> void:
	# Connect the animation_finished signal to handle explosion ending
	connect("animation_finished", _on_explosion_ended)
	
	# Play explosion animation
	self.play()

func _on_explosion_ended():
	explosion_ended.emit()  # Emit signal before freeing (optional if other nodes need to know)
	queue_free()  # Remove explosion node

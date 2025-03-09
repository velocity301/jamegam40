extends Sprite2D

var timer: Timer

func _ready() -> void:
	self.hide()  # Hide initially
	timer = Timer.new()  # Create a new timer
	timer.wait_time = 1.0  # Set the timer to wait for 1 second
	timer.one_shot = true  # Ensure the timer only runs once
	timer.connect("timeout",_on_timer_timeout)  # Connect the timeout signal to the hide function
	add_child(timer)  # Add the timer to the node tree

func _on_speed_up():
	self.show()  # Show the texture
	timer.start()  # Start the timer to hide the texture after 1 second

func _on_timer_timeout():
	self.hide()  # Hide the texture after 1 second

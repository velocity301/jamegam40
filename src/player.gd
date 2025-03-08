extends CharacterBody2D

@export var speed: float = 500.0
var score: int = 0  

func _process(delta):
	var direction := Vector2.ZERO
	direction.x = Input.get_action_strength("ui_right") - Input.get_action_strength("ui_left")
	direction.y = Input.get_action_strength("ui_down") - Input.get_action_strength("ui_up")

	if direction.length() > 0:
		direction = direction.normalized()

	velocity = direction * speed
	move_and_slide()

func add_score():
	score += 1
	print("Score: ", score)  # Replace with UI update

extends CharacterBody2D

@export var speed: float = 500.0

func _process(delta):
	var direction := Vector2.ZERO
	direction.x = Input.get_action_strength("move_right") - Input.get_action_strength("move_left")
	direction.y = Input.get_action_strength("move_down") - Input.get_action_strength("move_up")

	if direction.length() > 0:
		direction = direction.normalized()

	velocity = direction * speed * Global.game_speed
	move_and_slide()

func add_score():
	Global.score += 1000 # combo multiplier
	print("Score: ", Global.score)  # Replace with UI update

extends CharacterBody2D

@export var speed: float = 700.0
@onready var sprite = $AnimatedSprite2D
func _process(delta):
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

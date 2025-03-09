extends Node2D

func _process(delta: float) -> void:
	check_lives()
	
func check_lives():
	if Global.lives <= 0:  # Ensure it triggers at 0 or below
		print("UR DED")
		get_tree().change_scene_to_file("res://src/game_over/game_over.tscn")  # Change scene to Game Over

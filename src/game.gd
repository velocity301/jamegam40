extends Node2D

func _process(delta: float) -> void:
	check_lives()
	
func check_lives():
	if Global.lives == 0:
		print("UR DED")
		# get_tree().quit() UNCOMMENT THIS
		#TODO: create and change scene to game_over.tscn

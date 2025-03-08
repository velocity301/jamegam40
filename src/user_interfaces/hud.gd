extends Control

@onready var hearts = [
	$HBoxContainer/Heart1,
	$HBoxContainer/Heart2,
	$HBoxContainer/Heart3
]

func ready():
	update_hearts_display()
	
func _process(delta: float) -> void:
	update_hearts_display()

func update_hearts_display():
	for i in range(hearts.size()):
		hearts[i].visible = i < Global.lives

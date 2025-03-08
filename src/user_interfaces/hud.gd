extends Control

@onready var hearts = [
	$HBoxContainer/Heart1,
	$HBoxContainer/Heart2,
	$HBoxContainer/Heart3
]
@onready var score = $HBoxContainer2/ScoreNumber

func ready():
	update_hearts_display()
	
func _process(delta: float) -> void:
	update_hearts_display()
	update_score_display()
	
func update_hearts_display():
	for i in range(hearts.size()):
		hearts[i].visible = i < Global.lives

func update_score_display():
	score.text = str(Global.score)

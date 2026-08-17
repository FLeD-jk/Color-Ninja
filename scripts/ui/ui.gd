extends CanvasLayer

@onready var target_label = $TargetLabel
@onready var score_label = $ScoreLabel


func _ready():
	update_target_label()
	update_score()


func _process(delta):
	update_score()
	update_target_label()


func update_score():
	score_label.text = "SCORE: " + str(GameManager.score)


func update_target_label():
	match GameManager.current_target_color:
		GameManager.TargetColor.BLUE:
			target_label.text = "DESTROY BLUE"
		GameManager.TargetColor.YELLOW:
			target_label.text = "DESTROY YELLOW"
		GameManager.TargetColor.RED:
			target_label.text = "DESTROY RED"

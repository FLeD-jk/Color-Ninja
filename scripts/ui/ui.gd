extends CanvasLayer

@onready var target_label = $TargetLabel
@onready var score_label = $ScoreLabel
@onready var game_over_label = $GameOverLabel
@onready var restart_button = $RestartButton
@onready var lives_label = $LivesLabel
@onready var final_score_label = $FinalScoreLabel
@onready var best_score_label = $BestScoreLabel

func _ready():

	game_over_label.hide()
	restart_button.hide()
	restart_button.pressed.connect(_on_restart_button_pressed)
	final_score_label.hide()
	best_score_label.hide()
	
	GameManager.score_changed.connect(_on_score_changed)
	GameManager.target_color_changed.connect(_on_target_color_changed)
	GameManager.lives_changed.connect(_on_lives_changed)
	GameManager.game_over_signal.connect(_on_game_over)
	GameManager.game_started_signal.connect(_on_game_started)

	update_target_label()
	_on_score_changed(GameManager.score)
	_on_lives_changed(GameManager.lives)
	
func _on_score_changed(score) -> void:
	score_label.text = "SCORE: " + str(score)
	

func update_target_label():
	match GameManager.current_target_color:
		GameManager.TargetColor.BLUE:
			target_label.text = "DESTROY BLUE"
		GameManager.TargetColor.YELLOW:
			target_label.text = "DESTROY YELLOW"
		GameManager.TargetColor.RED:
			target_label.text = "DESTROY RED"


func _on_target_color_changed(_target_color) -> void:
	update_target_label()
	
func _on_game_over() -> void:
	final_score_label.text = "Score: " + str(GameManager.score)
	best_score_label.text = "Best: " + str(SaveManager.best_score)
	
	game_over_label.show()
	final_score_label.show()
	best_score_label.show()
	restart_button.show()


func _on_game_started() -> void:
	game_over_label.hide()
	final_score_label.hide()
	best_score_label.hide()
	restart_button.hide()


func _on_restart_button_pressed() -> void:
	GameManager.start_game()

func _on_lives_changed(lives) -> void:
	lives_label.text = "Lives: " + str(lives)

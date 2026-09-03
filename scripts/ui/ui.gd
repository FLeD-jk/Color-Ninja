extends CanvasLayer

@onready var target_label = $TargetLabel
@onready var score_label = $ScoreLabel
@onready var game_over_label = $GameOverLabel
@onready var restart_button = $RestartButton
@onready var menu_button = $MenuButton
@onready var lives_label = $LivesLabel
@onready var final_score_label = $FinalScoreLabel
@onready var best_score_label = $BestScoreLabel


func _ready():
	setup_ui_style()
	game_over_label.hide()
	restart_button.hide()
	restart_button.pressed.connect(_on_restart_button_pressed)
	menu_button.hide()
	menu_button.pressed.connect(_on_menu_button_pressed)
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


func setup_ui_style() -> void:
	apply_style_recursive(self)


func apply_style_recursive(node: Node) -> void:
	if node is Label or node is Button:
		node.add_theme_font_override("font", UI_Config.FONT)
		node.add_theme_color_override("font_outline_color", UI_Config.FONT_OUTLINE_COLOR)
		node.add_theme_constant_override("outline_size", UI_Config.OUTLINE_SIZE)
		node.add_theme_color_override("font_shadow_color", UI_Config.FONT_SHADOW_COLOR)
		node.add_theme_constant_override("shadow_offset_x", UI_Config.SHADOW_OFFSET_X)
		node.add_theme_constant_override("shadow_offset_y", UI_Config.SHADOW_OFFSET_Y)

	for child in node.get_children():
		apply_style_recursive(child)
			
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
	final_score_label.text = "Current score: " + str(GameManager.score)
	best_score_label.text = "Best score: " + str(SaveManager.best_score)
	
	game_over_label.show()
	final_score_label.show()
	best_score_label.show()
	restart_button.show()
	menu_button.show()


func _on_game_started() -> void:
	game_over_label.hide()
	final_score_label.hide()
	best_score_label.hide()
	restart_button.hide()
	menu_button.hide()

func _on_restart_button_pressed() -> void:
	GameManager.start_game()

func _on_menu_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu/main_menu.tscn")
	
func _on_lives_changed(lives) -> void:
	lives_label.text = "Lives: " + str(lives)

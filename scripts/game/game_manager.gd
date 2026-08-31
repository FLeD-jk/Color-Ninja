extends Node

enum TargetColor {
	BLUE,
	YELLOW,
	RED
}

var current_target_color: TargetColor
var score: int = 0
var correct_targets: int = 0
const TARGETS_TO_CHANGE = 5
var lives: int = 3
var game_time: float = 0.0
var target_change_id: int = 0

enum GameState {
	MENU,
	PLAYING,
	GAME_OVER
}

signal game_over_signal
signal game_started_signal
signal lives_changed(lives)
signal target_color_changed(target_color)
signal score_changed(score)

var current_state = GameState.MENU

func _ready() -> void:
	start_game()
	
func add_score(points: int):
	if points > 0:
		score += points
		correct_targets += 1

		if correct_targets >= TARGETS_TO_CHANGE:
			change_target_color()
	else:
		score = max(0, score + points)
		
	score_changed.emit(score)
	
func choose_target_color() -> void:
	current_target_color = randi_range(
		0,
		TargetColor.RED
	)

	target_color_changed.emit(current_target_color)
	
func change_target_color():
	current_target_color = (current_target_color + 1) % 3
	correct_targets = 0
	target_change_id += 1
	target_color_changed.emit(current_target_color)

func get_difficulty() -> float:
	return clamp(
		game_time / GameConfig.DIFFICULTY_TIME,
		0.0,
		1.0
	)
	
func _process(delta: float) -> void:
	if current_state == GameState.PLAYING:
		game_time += delta
		

func start_game() -> void:
	game_time = 0.0
	lives = 3
	score = 0
	correct_targets = 0
	target_change_id = 0
	current_state = GameState.PLAYING
	
	choose_target_color()
	
	game_started_signal.emit()
	lives_changed.emit(lives)
	score_changed.emit(score)
	
func target_missed(target_color) -> void:
	if target_color == current_target_color:
		lives -= 1
		lives_changed.emit(lives)

		if lives <= 0:
			game_over()


func game_over() -> void:
	current_state = GameState.GAME_OVER
	SaveManager.update_best_score(score)
	game_over_signal.emit()

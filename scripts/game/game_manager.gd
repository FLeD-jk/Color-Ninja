extends Node

enum TargetColor {
	BLUE,
	YELLOW,
	RED
}

var current_target_color: TargetColor = TargetColor.BLUE
var score: int = 0
var correct_targets: int = 0
const TARGETS_TO_CHANGE = 5

var game_time: float = 0.0
var game_started: bool = false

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

func change_target_color():
	current_target_color = (current_target_color + 1) % 3
	correct_targets = 0

func get_difficulty() -> float:
	return clamp(
		game_time / GameConfig.DIFFICULTY_TIME,
		0.0,
		1.0
	)
	
func _process(delta: float) -> void:
	if game_started:
		game_time += delta
		

func start_game() -> void:
	game_time = 0.0
	game_started = true

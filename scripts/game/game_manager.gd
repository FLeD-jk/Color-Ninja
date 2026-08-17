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

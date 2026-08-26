extends Node

const SAVE_PATH = "user://save_data.cfg"

var best_score: int = 0


func _ready() -> void:
	load_data()


func load_data() -> void:
	var config = ConfigFile.new()

	var error = config.load(SAVE_PATH)

	if error != OK:
		best_score = 0
		return

	best_score = config.get_value(
		"game",
		"best_score",
		0
	)


func save_data() -> void:
	var config = ConfigFile.new()

	config.set_value(
		"game",
		"best_score",
		best_score
	)

	config.save(SAVE_PATH)


func update_best_score(score: int) -> bool:
	if score > best_score:
		best_score = score
		save_data()
		return true

	return false

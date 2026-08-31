extends Node

const TARGET_SCENE = preload("res://scenes/objects/target.tscn")
const MAX_TARGETS = 30
@export var targets_container: Node

@onready var spawn_timer = $SpawnTimer


const BURST_CHANCE = 0.25
const BURST_MIN_TARGETS = 2
const BURST_MAX_TARGETS = 3
const SPAWN_INTERVAL_MIN = 0.4
const SPAWN_INTERVAL_MAX = 1.2

var spawn_x_min: float
var spawn_x_max: float
	
func _ready() -> void:
	GameManager.game_started_signal.connect(start_spawning)
	GameManager.game_over_signal.connect(stop_spawning)

	var spawn_zone_width = GameConfig.SCREEN_WIDTH * GameConfig.SPAWN_ZONE_WIDTH_RATIO

	spawn_x_min = (GameConfig.SCREEN_WIDTH - spawn_zone_width) / 2.0
	spawn_x_max = (GameConfig.SCREEN_WIDTH + spawn_zone_width) / 2.0
	

func spawn_target():
	if GameManager.current_state != GameManager.GameState.PLAYING:
		return

	if targets_container.get_child_count() >= MAX_TARGETS:
		return

	var target = TARGET_SCENE.instantiate()
	target.target_missed.connect(_on_target_missed)
	
	target.target_color = randi_range(
		0,
		GameManager.TargetColor.RED
	)
	
	target.target_change_id = GameManager.target_change_id
	
	target.position = Vector2(
		randf_range(spawn_x_min, spawn_x_max),
		GameConfig.SCREEN_HEIGHT - GameConfig.SPAWN_Y_OFFSET
	)

	target.velocity = Vector2(
		randf_range(
			GameConfig.MIN_HORIZONTAL_SPEED,
			GameConfig.MAX_HORIZONTAL_SPEED
		),
		randf_range(
			GameConfig.MIN_VERTICAL_SPEED,
			GameConfig.MAX_VERTICAL_SPEED
		)
	)

	target.gravity_force = randf_range(
		GameConfig.MIN_GRAVITY,
		GameConfig.MAX_GRAVITY
	)

	target.rotation_speed = randf_range(-3.0, 3.0)

	targets_container.add_child(target)

	target.update_sprite()


func spawn_burst():
	var target_count = randi_range(
		BURST_MIN_TARGETS,
		BURST_MAX_TARGETS
	)

	for i in range(target_count):
		spawn_target()
		
		
func _on_spawn_timer_timeout() -> void:
	if randf() < BURST_CHANCE:
		spawn_burst()
	else:
		spawn_target()

	var difficulty = GameManager.get_difficulty()

	var spawn_interval = lerp(
		GameConfig.SPAWN_INTERVAL_EASY,
		GameConfig.SPAWN_INTERVAL_HARD,
		difficulty
	)

	spawn_timer.wait_time = randf_range(
		spawn_interval * 0.85,
		spawn_interval * 1.15
	)

func _on_target_missed(target_color) -> void:
	GameManager.target_missed(target_color)
	

func stop_spawning() -> void:
	spawn_timer.stop()

	for target in targets_container.get_children():
		target.queue_free()

func start_spawning() -> void:
	spawn_timer.start()

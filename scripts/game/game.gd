extends Node2D


const TARGET_SCENE = preload("res://scenes/objects/target.tscn")

@onready var targets = $Targets
@onready var spawn_timer = $SpawnTimer


func _ready():
	spawn_targets()

func _on_spawn_timer_timeout():
	spawn_targets()
	
func spawn_targets():
	var target = TARGET_SCENE.instantiate()

	target.target_color = randi_range(0,GameManager.TargetColor.RED)
	target.position = Vector2(
	randf_range(100.0, GameConfig.SCREEN_WIDTH - 100.0),
	GameConfig.SCREEN_HEIGHT + 100.0
	)

	target.velocity = Vector2(
		randf_range(-800.0, 800.0),
		randf_range(-2300.0, -1800.0)
	)
	target.gravity_force = randf_range(1200.0, 1600.0)
	target.rotation_speed = randf_range(-3.0, 3.0)
	
	targets.add_child(target)

extends Area2D

@export var target_color = GameManager.TargetColor.BLUE
@onready var sprite: Sprite2D = get_node_or_null("Sprite2D")
signal target_missed(target_color)
var gravity_force: float = 1400.0
var velocity: Vector2
@export var rotation_speed: float = 0.0
var target_change_id: int = 0

const POP_PARTICLES = preload("res://scenes/effects/pop_particles.tscn")
const BLUE_BALL = preload("res://assets/balls/ball_blue.png")
const YELLOW_BALL = preload("res://assets/balls/ball_yellow.png")
const RED_BALL = preload("res://assets/balls/ball_red.png")

func _ready():
	pass

#func create_circle():
	#var polygon = $Polygon2D
#
	#var points = PackedVector2Array()
	#var radius = 60.0
	#var segments = 32
#
	#for i in range(segments):
		#var angle = TAU * i / segments
		#var point = Vector2(cos(angle), sin(angle)) * radius
		#points.append(point)
#
	#polygon.polygon = points
	#polygon.color = get_target_color()

#func get_target_color() -> Color:
	#match target_color:
		#GameManager.TargetColor.BLUE:
			#return Color("#3498db")
		#GameManager.TargetColor.YELLOW:
			#return Color("#f1c40f")
		#GameManager.TargetColor.RED:
			#return Color("#e74c3c")
	#
	#return Color.WHITE
	
func update_sprite() -> void:
	match target_color:
		GameManager.TargetColor.BLUE:
			sprite.texture = BLUE_BALL

		GameManager.TargetColor.YELLOW:
			sprite.texture = YELLOW_BALL

		GameManager.TargetColor.RED:
			sprite.texture = RED_BALL
	
func _input_event(viewport, event, shape_idx):
	if event is InputEventScreenTouch and event.pressed:
		print("Target pressed!")
		check_target()

	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			print("Target pressed!")
			check_target()
	
func check_target():
	if target_color == GameManager.current_target_color:
		GameManager.add_score(1)
	else:
		GameManager.add_score(-1)

	pop_animation()

func pop_animation():
	var pop = POP_PARTICLES.instantiate()
	var particles = pop.get_node("GPUParticles2D")

	particles.texture = sprite.texture
	pop.global_position = global_position

	get_tree().current_scene.add_child(pop)

	particles.restart()
	particles.emitting = true

	var tween = create_tween()

	tween.tween_property(
		sprite,
		"scale",
		Vector2(4.2, 4.2),
		0.025
	)

	tween.tween_property(
		sprite,
		"scale",
		Vector2(3.0, 3.0),
		0.025
	)

	tween.tween_callback(queue_free)
		
func _process(delta):
	velocity.y += gravity_force * delta
	position += velocity * delta
	rotation += rotation_speed * delta

	if position.y < -GameConfig.BORDER \
	or position.y > GameConfig.SCREEN_HEIGHT + GameConfig.BORDER \
	or position.x < -GameConfig.BORDER \
	or position.x > GameConfig.SCREEN_WIDTH + GameConfig.BORDER:

		if target_change_id == GameManager.target_change_id \
		and target_color == GameManager.current_target_color:
			target_missed.emit(target_color)

		queue_free()
		

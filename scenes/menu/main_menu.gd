extends Node2D

@onready var start_button = $StartButton
@onready var best_score_label = $BestScoreLabel

func _ready() -> void:
	setup_ui_style()
	best_score_label.text = "BEST SCORE: " + str(SaveManager.best_score)
	start_button.pressed.connect(_on_start_button_pressed)
	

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

func _on_start_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/main/main.tscn")

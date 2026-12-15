extends Control

@export var restart_scene_path: String = "res://Game.tscn"
@export var title_scene_path: String = "res://MainMenu.tscn"

@onready var restart_button: Button = get_node_or_null("CenterContainer/VBoxContainer/RestartButton")
@onready var title_button: Button = get_node_or_null("CenterContainer/VBoxContainer/TitleButton")

func _ready() -> void:
	if restart_button != null:
		restart_button.pressed.connect(_on_restart_pressed)
	else:
		push_warning("RestartButton not found at CenterContainer/VBoxContainer/RestartButton")

	if title_button != null:
		title_button.pressed.connect(_on_title_pressed)
	else:
		push_warning("TitleButton not found at CenterContainer/VBoxContainer/TitleButton")

func _on_restart_pressed() -> void:
	_go_to_scene(restart_scene_path)

func _on_title_pressed() -> void:
	_go_to_scene(title_scene_path)

func _go_to_scene(scene_path: String) -> void:
	get_tree().paused = false
	if ResourceLoader.exists(scene_path):
		get_tree().change_scene_to_file(scene_path)
	else:
		push_error("Scene file does not exist: " + scene_path)

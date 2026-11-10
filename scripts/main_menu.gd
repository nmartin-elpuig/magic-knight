extends Control

const CONTROLS_SCENE := preload("res://scenes/controls.tscn")

@onready var play_button: Button = $Center/VBox/PlayButton
@onready var controls_button: Button = $Center/VBox/ControlsButton
@onready var quit_button: Button = $Center/VBox/QuitButton


func _ready() -> void:
	play_button.pressed.connect(GameState.start_game)
	controls_button.pressed.connect(_open_controls)
	quit_button.pressed.connect(get_tree().quit)
	play_button.grab_focus()


func _open_controls() -> void:
	var panel := CONTROLS_SCENE.instantiate()
	add_child(panel)
	panel.closed.connect(func(): play_button.grab_focus())

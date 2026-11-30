extends Control

const CONTROLS_SCENE := preload("res://scenes/controls.tscn")
const SETTINGS_SCENE := preload("res://scenes/settings.tscn")

@onready var play_button: Button = $Center/VBox/PlayButton
@onready var controls_button: Button = $Center/VBox/ControlsButton
@onready var settings_button: Button = $Center/VBox/SettingsButton
@onready var quit_button: Button = $Center/VBox/QuitButton


func _ready() -> void:
	play_button.pressed.connect(GameState.start_game)
	controls_button.pressed.connect(_open_controls)
	settings_button.pressed.connect(_open_settings)
	quit_button.pressed.connect(get_tree().quit)
	play_button.grab_focus()


func _open_controls() -> void:
	var panel := CONTROLS_SCENE.instantiate()
	add_child(panel)
	panel.closed.connect(func(): play_button.grab_focus())


func _open_settings() -> void:
	var panel := SETTINGS_SCENE.instantiate()
	add_child(panel)
	panel.closed.connect(func(): settings_button.grab_focus())

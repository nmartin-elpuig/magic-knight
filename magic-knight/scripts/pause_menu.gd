extends CanvasLayer
## Menu de pausa (Esc) y reinicio rapido (R). Pon una instancia en cada nivel.

const CONTROLS_SCENE := preload("res://scenes/controls.tscn")
const SETTINGS_SCENE := preload("res://scenes/settings.tscn")

@onready var panel: Control = $Panel
@onready var resume_button: Button = $Panel/Center/VBox/ResumeButton
@onready var restart_button: Button = $Panel/Center/VBox/RestartButton
@onready var controls_button: Button = $Panel/Center/VBox/ControlsButton
@onready var settings_button: Button = $Panel/Center/VBox/SettingsButton
@onready var menu_button: Button = $Panel/Center/VBox/MenuButton


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS
	panel.visible = false
	resume_button.pressed.connect(_resume)
	restart_button.pressed.connect(GameState.restart_level)
	controls_button.pressed.connect(_open_controls)
	settings_button.pressed.connect(_open_settings)
	menu_button.pressed.connect(GameState.go_to_menu)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		if panel.visible:
			_resume()
		else:
			_pause()
	elif event.is_action_pressed("restart"):
		GameState.restart_level()


func _pause() -> void:
	panel.visible = true
	get_tree().paused = true
	Audio.duck(true)
	resume_button.grab_focus()


func _resume() -> void:
	panel.visible = false
	get_tree().paused = false
	Audio.duck(false)


func _open_controls() -> void:
	var c := CONTROLS_SCENE.instantiate()
	add_child(c)
	c.closed.connect(func(): controls_button.grab_focus())


func _open_settings() -> void:
	var s := SETTINGS_SCENE.instantiate()
	add_child(s)
	s.closed.connect(func(): settings_button.grab_focus())

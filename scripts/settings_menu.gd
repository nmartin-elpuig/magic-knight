extends Control
## Pantalla de ajustes. Se puede instanciar desde el menu y desde la pausa.

signal closed

@onready var music_slider: HSlider = $Center/VBox/MusicSlider
@onready var sfx_slider: HSlider = $Center/VBox/SfxSlider
@onready var fullscreen_check: CheckButton = $Center/VBox/FullscreenCheck
@onready var back_button: Button = $Center/VBox/BackButton


func _ready() -> void:
	# Primero ponemos los valores y despues conectamos, para no disparar señales de más.
	music_slider.value = Settings.music_volume
	sfx_slider.value = Settings.sfx_volume
	fullscreen_check.button_pressed = Settings.fullscreen

	music_slider.value_changed.connect(Settings.set_music_volume)
	sfx_slider.value_changed.connect(Settings.set_sfx_volume)
	sfx_slider.drag_ended.connect(func(_changed): Audio.play_sfx("coin"))  # prueba de volumen
	fullscreen_check.toggled.connect(Settings.set_fullscreen)
	back_button.pressed.connect(_close)
	music_slider.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		_close()


func _close() -> void:
	Settings.save_settings()
	closed.emit()
	queue_free()

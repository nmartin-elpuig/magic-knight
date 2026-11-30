extends Control
## Pantalla de controles. Se puede instanciar desde el menu y desde la pausa.

signal closed

@onready var back_button: Button = $Center/VBox/BackButton


func _ready() -> void:
	back_button.pressed.connect(_close)
	back_button.grab_focus()


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("pause"):
		get_viewport().set_input_as_handled()
		_close()


func _close() -> void:
	closed.emit()
	queue_free()

extends CanvasLayer

@onready var contador_monedas: Label = $ContadorMonedas

func _ready() -> void:
	visible = true
	var game_manager = get_node("%gameManager")
	game_manager.puntuacion_actualizada.connect(_on_puntuacion_actualizada)
	_add_level_label()
	_add_shoot_hint()


func _on_puntuacion_actualizada(puntuacion_actual: int) -> void:
	contador_monedas.text = str(puntuacion_actual)


func _add_level_label() -> void:
	var label := Label.new()
	label.text = "Nivel %d/%d - %s" % [GameState.current_level + 1, GameState.LEVELS.size(), GameState.LEVEL_NAMES[GameState.current_level]]
	label.add_theme_font_override("font", load("res://assets/fonts/PixelOperator8-Bold.ttf"))
	label.add_theme_font_size_override("font_size", 16)
	label.add_theme_color_override("font_color", Color(0, 0.0126, 0.0126, 1))
	label.position = Vector2(20, 90)
	add_child(label)


## Aviso temporal (solo la primera vez que se juega) para enseñar a disparar.
func _add_shoot_hint() -> void:
	if GameState.shoot_hint_seen:
		return
	GameState.shoot_hint_seen = true
	var label := Label.new()
	label.text = "F / X: lanzar magia"
	label.add_theme_font_override("font", load("res://assets/fonts/PixelOperator8-Bold.ttf"))
	label.add_theme_font_size_override("font_size", 16)
	label.add_theme_color_override("font_color", Color(0, 0.0126, 0.0126, 1))
	label.position = Vector2(20, 114)
	add_child(label)
	var tween := create_tween()
	tween.tween_interval(6.0)
	tween.tween_property(label, "modulate:a", 0.0, 1.0)
	tween.tween_callback(label.queue_free)

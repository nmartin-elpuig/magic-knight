extends CanvasLayer
## Autoload "Transition": fundido a negro entre escenas.
##   Transition.change_scene("res://scenes/level_2.tscn")
##   Transition.reload_scene()

const FADE_TIME := 0.25

var _rect: ColorRect
var _busy := false


func _ready() -> void:
	layer = 100
	process_mode = Node.PROCESS_MODE_ALWAYS
	_rect = ColorRect.new()
	_rect.color = Color(0, 0, 0, 0)
	_rect.set_anchors_preset(Control.PRESET_FULL_RECT)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(_rect)


func change_scene(path: String) -> void:
	_run(func(): get_tree().change_scene_to_file(path))


func reload_scene() -> void:
	_run(func(): get_tree().reload_current_scene())


func _run(action: Callable) -> void:
	if _busy:
		return
	_busy = true
	Engine.time_scale = 1.0
	_rect.mouse_filter = Control.MOUSE_FILTER_STOP  # bloquea clicks durante el fundido
	get_tree().paused = true
	await _fade_to(1.0)
	get_tree().paused = false
	action.call()
	# Esperamos a que la escena nueva este lista antes de aclarar.
	await get_tree().process_frame
	await get_tree().process_frame
	await _fade_to(0.0)
	_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE
	_busy = false


func _fade_to(alpha: float) -> void:
	var tween := create_tween()
	tween.tween_property(_rect, "color:a", alpha, FADE_TIME)
	await tween.finished

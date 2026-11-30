extends AnimatableBody2D
## Plataforma que va y vuelve. Cambia "travel" (en pixeles) y "duration" (segundos por trayecto)
## desde el Inspector de cada instancia.

@export var travel := Vector2(48, 0)
@export var duration := 2.0


func _ready() -> void:
	var start := position
	var tween := create_tween().set_loops()
	tween.set_process_mode(Tween.TWEEN_PROCESS_PHYSICS)
	tween.tween_property(self, "position", start + travel, duration)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	tween.tween_property(self, "position", start, duration)\
		.set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)

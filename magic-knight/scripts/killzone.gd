extends Area2D

const Fx = preload("res://scripts/fx.gd")

@onready var timer = $Timer

func _on_body_entered(body: Node2D) -> void:
	# Si el jugador ya murio (su colision esta borrada) no volvemos a procesarlo.
	var shape := body.get_node_or_null("CollisionShape2D")
	if shape == null:
		return
	print("You died!")
	Audio.play_sfx("hurt")
	Fx.burst(get_tree().current_scene, body.global_position + Vector2(0, -8), Color(0.9, 0.9, 1.0), 12)
	Engine.time_scale = 0.5
	shape.queue_free()
	timer.start()


func _on_timer_timeout() -> void:
	Transition.reload_scene()

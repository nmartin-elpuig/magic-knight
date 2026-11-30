extends Area2D

const Fx = preload("res://scripts/fx.gd")

@onready var game_manager: Node = %gameManager


func _on_body_entered(body: Node2D) -> void:
	Audio.play_sfx("coin")
	Fx.burst(get_tree().current_scene, global_position, Color(1.0, 0.85, 0.25), 8, 45.0)
	game_manager.incrementa_un_punto()
	queue_free()

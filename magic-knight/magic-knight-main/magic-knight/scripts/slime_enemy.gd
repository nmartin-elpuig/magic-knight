extends Node2D

const Fx = preload("res://scripts/fx.gd")

const SPEED = 60

## Si es mayor que 0, el slime da la vuelta al alejarse esta distancia (px) de su punto inicial.
## Con 0 se comporta como antes (solo gira al chocar con una pared).
@export var patrol_range := 0.0

var direccion = 1
var _start_x := 0.0
var _dead := false

@onready var ray_cast_derecha: RayCast2D = $RayCastDerecha
@onready var ray_cast_izquierda: RayCast2D = $RayCastIzquierda
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	_start_x = position.x


func _process(delta: float) -> void:
	if _dead:
		return

	if ray_cast_derecha.is_colliding():
		direccion = -1
		animated_sprite.flip_h = true
	if ray_cast_izquierda.is_colliding():
		direccion = 1
		animated_sprite.flip_h = false

	if patrol_range > 0.0:
		if position.x >= _start_x + patrol_range:
			direccion = -1
			animated_sprite.flip_h = true
		elif position.x <= _start_x - patrol_range:
			direccion = 1
			animated_sprite.flip_h = false

	position.x += direccion * SPEED * delta


## Lo llama el disparo magico (grupo "hurtbox").
func hit(_damage := 1) -> void:
	if _dead:
		return
	_dead = true
	Audio.play_sfx("hit")
	Fx.burst(get_tree().current_scene, global_position + Vector2(0, -8), Color(0.45, 0.85, 0.35), 14)
	$Killzone.set_deferred("monitoring", false)
	$Hurtbox.set_deferred("monitorable", false)
	var tween := create_tween().set_parallel(true)
	tween.tween_property(animated_sprite, "scale", Vector2(1.5, 0.0), 0.2)
	tween.tween_property(animated_sprite, "modulate:a", 0.0, 0.2)
	tween.finished.connect(queue_free)

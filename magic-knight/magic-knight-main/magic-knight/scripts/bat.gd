extends Node2D
## Murcielago: vuela de lado a lado ondulando. Tocarlo mata al jugador;
## un disparo magico lo elimina. Cambia los valores desde el Inspector.

const Fx = preload("res://scripts/fx.gd")

@export var speed := 40.0
@export var patrol_range := 48.0
@export var bob_amplitude := 10.0
@export var bob_speed := 3.0

var _start := Vector2.ZERO
var _dir := 1.0
var _t := 0.0
var _dead := false

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	_start = position
	_t = randf() * TAU  # cada murcielago ondula desfasado


func _process(delta: float) -> void:
	if _dead:
		return
	_t += delta * bob_speed
	position.x += _dir * speed * delta
	if position.x >= _start.x + patrol_range:
		_dir = -1.0
	elif position.x <= _start.x - patrol_range:
		_dir = 1.0
	position.y = _start.y + sin(_t) * bob_amplitude
	sprite.flip_h = _dir < 0.0


func hit(_damage := 1) -> void:
	if _dead:
		return
	_dead = true
	Audio.play_sfx("hit", 1.2)
	Fx.burst(get_tree().current_scene, global_position, Color(0.55, 0.3, 0.8), 14)
	$Killzone.set_deferred("monitoring", false)
	$Hurtbox.set_deferred("monitorable", false)
	var tween := create_tween().set_parallel(true)
	tween.tween_property(sprite, "scale", Vector2(0.2, 1.6), 0.2)
	tween.tween_property(sprite, "modulate:a", 0.0, 0.2)
	tween.finished.connect(queue_free)

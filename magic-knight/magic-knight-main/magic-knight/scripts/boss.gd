extends Node2D
## Rey Slime: patrulla la arena, salta hacia el jugador cada pocos segundos y
## se enfurece (mas rapido) por debajo de la mitad de vida. Tocarlo mata al
## jugador; solo los disparos magicos le hacen daño.

signal defeated

const Fx = preload("res://scripts/fx.gd")

const GRAVITY := 700.0
const JUMP_VELOCITY := -190.0
const JUMP_SPEED_X := 90.0

@export var max_health := 10
@export var walk_speed := 38.0
@export var min_x := 24.0
@export var max_x := 264.0
@export var jump_interval := 3.2

var health := 10
var direction := -1.0

var _vy := 0.0
var _on_floor := true
var _dead := false
var _floor_y := 0.0
var _jump_timer := 0.0

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D
@onready var killzone: Area2D = $Killzone
@onready var hurtbox: Area2D = $Hurtbox


func _ready() -> void:
	health = max_health
	_floor_y = position.y
	_jump_timer = jump_interval


func _process(delta: float) -> void:
	if _dead:
		return

	var enraged := health <= max_health / 2
	var speed := walk_speed * (1.6 if enraged else 1.0)

	if _on_floor:
		position.x += direction * speed * delta
		_jump_timer -= delta * (1.5 if enraged else 1.0)
		if _jump_timer <= 0.0:
			_jump()
	else:
		position.x += direction * JUMP_SPEED_X * delta
		_vy += GRAVITY * delta
		position.y += _vy * delta
		if position.y >= _floor_y:
			position.y = _floor_y
			_vy = 0.0
			_on_floor = true
			_jump_timer = jump_interval
			_land()

	if position.x <= min_x:
		position.x = min_x
		direction = 1.0
	elif position.x >= max_x:
		position.x = max_x
		direction = -1.0
	sprite.flip_h = direction < 0.0


func _jump() -> void:
	var player := get_tree().get_first_node_in_group("player") as Node2D
	if player:
		direction = 1.0 if player.global_position.x > global_position.x else -1.0
	_vy = JUMP_VELOCITY
	_on_floor = false
	Audio.play_sfx("jump", 0.5)


func _land() -> void:
	Audio.play_sfx("boss_hit", 0.8)
	Fx.burst(get_tree().current_scene, global_position, Color(0.8, 0.5, 0.8), 8, 50.0)


func hit(damage := 1) -> void:
	if _dead:
		return
	health -= damage
	Audio.play_sfx("boss_hit")
	queue_redraw()
	# Destello blanco al recibir daño.
	sprite.modulate = Color(3, 3, 3)
	create_tween().tween_property(sprite, "modulate", Color.WHITE, 0.15)
	if health <= 0:
		_die()


func _die() -> void:
	_dead = true
	killzone.set_deferred("monitoring", false)
	hurtbox.set_deferred("monitorable", false)
	queue_redraw()
	Audio.play_sfx("explosion")
	for i in 4:
		Fx.burst(get_tree().current_scene, global_position + Vector2(randf_range(-14, 14), randf_range(-30, -4)), Color(0.9, 0.35, 0.6), 16, 90.0)
	var tween := create_tween().set_parallel(true)
	tween.tween_property(self, "scale", Vector2(1.4, 0.0), 0.6)
	tween.tween_property(self, "modulate:a", 0.0, 0.6)
	await tween.finished
	defeated.emit()
	queue_free()


# Barra de vida sobre la cabeza.
func _draw() -> void:
	if _dead:
		return
	var w := 40.0
	var h := 4.0
	var origin := Vector2(-w / 2.0, -54.0)
	draw_rect(Rect2(origin - Vector2(1, 1), Vector2(w + 2, h + 2)), Color(0, 0, 0, 0.8))
	draw_rect(Rect2(origin, Vector2(w * float(health) / float(max_health), h)), Color(0.9, 0.2, 0.3))

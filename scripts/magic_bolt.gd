extends Area2D
## Proyectil magico del caballero. Vuela recto, daña enemigos ("hurtbox") y
## desaparece al chocar con el escenario o al recorrer MAX_DISTANCE.

const Fx = preload("res://scripts/fx.gd")

const SPEED := 240.0
const MAX_DISTANCE := 260.0
const BOLT_COLOR := Color(0.4, 0.8, 1.0)

var direction := 1.0
var damage := 1

var _travelled := 0.0
var _done := false

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	sprite.flip_h = direction < 0.0
	body_entered.connect(_on_body_entered)
	area_entered.connect(_on_area_entered)


func _physics_process(delta: float) -> void:
	var step := direction * SPEED * delta
	position.x += step
	_travelled += absf(step)
	if _travelled >= MAX_DISTANCE:
		_finish()


func _on_body_entered(_body: Node2D) -> void:
	# Suelo, paredes y plataformas.
	_finish()


func _on_area_entered(area: Area2D) -> void:
	# Las monedas, la meta, etc. tambien son Area2D: solo reaccionamos a enemigos.
	if _done or not area.is_in_group("hurtbox"):
		return
	var target := area.get_parent()
	if target and target.has_method("hit"):
		target.hit(damage)
	_finish()


func _finish() -> void:
	if _done:
		return
	_done = true
	Fx.burst(get_tree().current_scene, global_position, BOLT_COLOR, 6, 40.0)
	queue_free()

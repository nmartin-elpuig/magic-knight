extends Node2D

const SPEED = 60

## Si es mayor que 0, el slime da la vuelta al alejarse esta distancia (px) de su punto inicial.
## Con 0 se comporta como antes (solo gira al chocar con una pared).
@export var patrol_range := 0.0

var direccion = 1
var _start_x := 0.0

@onready var ray_cast_derecha: RayCast2D = $RayCastDerecha
@onready var ray_cast_izquierda: RayCast2D = $RayCastIzquierda
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	_start_x = position.x


func _process(delta: float) -> void:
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

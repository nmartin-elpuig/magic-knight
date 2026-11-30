extends CharacterBody2D


const SPEED = 130.0
const JUMP_VELOCITY = -300.0

const BOLT_SCENE := preload("res://scenes/magic_bolt.tscn")
const SHOOT_COOLDOWN := 0.3  # segundos entre disparos
const MAX_BOLTS := 3         # disparos simultaneos en pantalla

var _shoot_timer := 0.0

@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


func _ready() -> void:
	add_to_group("player")


func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		Audio.play_sfx("jump")

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	
	# Get th einput direccion -1, 0, 1
	var direction := Input.get_axis("move_left", "move_right")
	
	# Flip the sprite
	if direction > 0:
		animated_sprite.flip_h = false
	elif direction < 0:
		animated_sprite.flip_h = true
   
	# Play animations
	if is_on_floor():
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("run")
	else:
		animated_sprite.play("jump")
	
	
	# Applymovement
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	# Shoot
	_shoot_timer = maxf(_shoot_timer - delta, 0.0)
	if Input.is_action_just_pressed("shoot"):
		_try_shoot()

	move_and_slide()


func _try_shoot() -> void:
	if _shoot_timer > 0.0:
		return
	# Tras morir se borra la colision del jugador: no se puede disparar.
	if not has_node("CollisionShape2D"):
		return
	if get_tree().get_nodes_in_group("player_bolts").size() >= MAX_BOLTS:
		return
	_shoot_timer = SHOOT_COOLDOWN
	var facing := -1.0 if animated_sprite.flip_h else 1.0
	var bolt := BOLT_SCENE.instantiate()
	bolt.direction = facing
	get_parent().add_child(bolt)
	bolt.global_position = global_position + Vector2(10.0 * facing, -10.0)
	Audio.play_sfx("shoot")

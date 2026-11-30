extends RefCounted
## Efectos visuales sencillos reutilizables.
## Uso:  const Fx = preload("res://scripts/fx.gd")
##       Fx.burst(get_tree().current_scene, global_position, Color.WHITE)


## Explosion de particulas pequenas que se borra sola.
static func burst(world: Node, pos: Vector2, color: Color, amount := 12, speed := 70.0) -> void:
	if world == null or not world.is_inside_tree():
		return
	var p := CPUParticles2D.new()
	p.one_shot = true
	p.emitting = false
	p.amount = amount
	p.lifetime = 0.45
	p.explosiveness = 1.0
	p.direction = Vector2(0, -1)
	p.spread = 180.0
	p.initial_velocity_min = speed * 0.5
	p.initial_velocity_max = speed
	p.gravity = Vector2(0, 220)
	p.scale_amount_min = 1.0
	p.scale_amount_max = 2.0
	p.color = color
	p.z_index = 10
	world.add_child(p)
	p.global_position = pos
	p.emitting = true
	world.get_tree().create_timer(p.lifetime + 0.3).timeout.connect(p.queue_free)

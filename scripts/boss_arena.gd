extends Node2D
## Nivel 6: arena del jefe. Construye el suelo y las paredes con el tileset,
## muestra los avisos y activa la meta cuando el Rey Slime cae.

const TILESET := preload("res://assets/sprites/world_tileset.png")
const FONT := preload("res://assets/fonts/PixelOperator8-Bold.ttf")
const TILE := 16
const ARENA_TILES := 18      # 18 * 16 = 288 px de ancho
const FLOOR_ROWS := 3
const WALL_ROWS := 12

# Tiles de piedra gris del tileset (columna 8): fila 0 = borde superior, fila 1 = relleno.
const STONE_TOP := Rect2(128, 0, 16, 16)
const STONE_FILL := Rect2(128, 16, 16, 16)

@onready var boss: Node2D = $Boss
@onready var goal: Area2D = $Goal


func _ready() -> void:
	_build_scenery()
	_build_stars()
	goal.visible = false
	goal.set_deferred("monitoring", false)
	boss.defeated.connect(_on_boss_defeated)
	_show_banner("Derrota al Rey Slime!", 3.5)


func _on_boss_defeated() -> void:
	goal.visible = true
	goal.set_deferred("monitoring", true)
	Audio.play_sfx("power_up")
	_show_banner("Rey Slime derrotado! Ve a la meta", 4.0)


func _tile(region: Rect2, center: Vector2) -> void:
	var s := Sprite2D.new()
	s.texture = TILESET
	s.region_enabled = true
	s.region_rect = region
	s.position = center
	s.z_index = -1
	add_child(s)


func _build_scenery() -> void:
	for i in ARENA_TILES:
		_tile(STONE_TOP, Vector2(i * TILE + 8, 8))
		for row in range(1, FLOOR_ROWS):
			_tile(STONE_FILL, Vector2(i * TILE + 8, row * TILE + 8))
	for row in WALL_ROWS:
		var y := -8.0 - row * TILE
		_tile(STONE_FILL, Vector2(-8, y))
		_tile(STONE_FILL, Vector2(ARENA_TILES * TILE + 8, y))


func _build_stars() -> void:
	var rng := RandomNumberGenerator.new()
	rng.seed = 12345
	for i in 40:
		var star := ColorRect.new()
		star.size = Vector2(1, 1)
		star.color = Color(1, 1, 1, rng.randf_range(0.3, 0.9))
		star.position = Vector2(rng.randf_range(-20, 310), rng.randf_range(-190, -10))
		star.z_index = -15
		add_child(star)


func _show_banner(text: String, seconds: float) -> void:
	var layer := CanvasLayer.new()
	layer.layer = 5
	add_child(layer)
	var label := Label.new()
	label.text = text
	label.add_theme_font_override("font", FONT)
	label.add_theme_font_size_override("font_size", 24)
	label.add_theme_color_override("font_color", Color.WHITE)
	label.add_theme_color_override("font_outline_color", Color.BLACK)
	label.add_theme_constant_override("outline_size", 6)
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	layer.add_child(label)
	label.set_anchors_and_offsets_preset(Control.PRESET_TOP_WIDE)
	label.offset_top = 110.0
	label.offset_bottom = 150.0
	var tween := create_tween()
	tween.tween_interval(seconds)
	tween.tween_property(label, "modulate:a", 0.0, 0.6)
	tween.tween_callback(layer.queue_free)

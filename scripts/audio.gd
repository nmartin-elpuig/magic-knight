extends Node
## Autoload "Audio": musica de fondo y efectos de sonido.
##   Audio.play_sfx("coin")          -> reproduce un efecto
##   Audio.duck(true / false)        -> baja / sube la musica (la usa la pausa)
## Todos los botones del juego suenan automaticamente al pulsarlos.

const MUSIC := preload("res://assets/music/time_for_adventure.mp3")
const SFX := {
	"jump": preload("res://assets/sounds/jump.wav"),
	"coin": preload("res://assets/sounds/coin.wav"),
	"tap": preload("res://assets/sounds/tap.wav"),
	"power_up": preload("res://assets/sounds/power_up.wav"),
	"hurt": preload("res://assets/sounds/hurt.wav"),
	"explosion": preload("res://assets/sounds/explosion.wav"),
	"shoot": preload("res://assets/sounds/shoot.wav"),
	"hit": preload("res://assets/sounds/hit.wav"),
	"boss_hit": preload("res://assets/sounds/boss_hit.wav"),
}

const MUSIC_DB := -8.0
const DUCKED_DB := -18.0
const POOL_SIZE := 10

var _music: AudioStreamPlayer
var _pool: Array[AudioStreamPlayer] = []
var _next := 0
var _duck_tween: Tween


func _ready() -> void:
	process_mode = Node.PROCESS_MODE_ALWAYS

	_music = AudioStreamPlayer.new()
	_music.stream = MUSIC
	_music.stream.set("loop", true)
	_music.bus = Settings.BUS_MUSIC
	_music.volume_db = MUSIC_DB
	_music.finished.connect(_music.play)  # por si el bucle del mp3 no estuviera activo
	add_child(_music)
	_music.play()

	for i in POOL_SIZE:
		var p := AudioStreamPlayer.new()
		p.bus = Settings.BUS_SFX
		add_child(p)
		_pool.append(p)

	# Sonido de "click" en cualquier boton que aparezca en el juego.
	get_tree().node_added.connect(_on_node_added)


func play_sfx(sfx_name: String, pitch := 1.0) -> void:
	var stream: AudioStream = SFX.get(sfx_name)
	if stream == null:
		push_warning("Audio: sonido desconocido '%s'" % sfx_name)
		return
	var player := _pool[_next]
	_next = (_next + 1) % _pool.size()
	player.stream = stream
	player.pitch_scale = pitch * randf_range(0.96, 1.04)
	player.play()


func duck(enabled: bool) -> void:
	if _duck_tween:
		_duck_tween.kill()
	_duck_tween = create_tween()
	_duck_tween.tween_property(_music, "volume_db", DUCKED_DB if enabled else MUSIC_DB, 0.3)


func _on_node_added(node: Node) -> void:
	if node is BaseButton and not node.pressed.is_connected(_on_button_pressed):
		node.pressed.connect(_on_button_pressed)


func _on_button_pressed() -> void:
	play_sfx("tap")

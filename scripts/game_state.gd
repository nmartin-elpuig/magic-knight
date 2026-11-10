extends Node
## Autoload "GameState": controla en que nivel estamos y los cambios de escena.

const MENU_SCENE := "res://scenes/main_menu.tscn"
const VICTORY_SCENE := "res://scenes/victory.tscn"
const LEVELS: Array[String] = [
	"res://scenes/game.tscn",     # Nivel 1 (tu nivel original)
	"res://scenes/level_2.tscn",
	"res://scenes/level_3.tscn",
	"res://scenes/level_4.tscn",
	"res://scenes/level_5.tscn",
]

const LEVEL_NAMES: Array[String] = ["Pradera", "Desierto", "Hielo", "Magia", "Noche"]

var current_level := 0


func start_game() -> void:
	current_level = 0
	_load_current()


func restart_level() -> void:
	_load_current()


func next_level() -> void:
	current_level += 1
	if current_level >= LEVELS.size():
		current_level = 0
		_change_scene(VICTORY_SCENE)
	else:
		_load_current()


func go_to_menu() -> void:
	_change_scene(MENU_SCENE)


func _load_current() -> void:
	_change_scene(LEVELS[current_level])


func _change_scene(path: String) -> void:
	get_tree().paused = false
	Engine.time_scale = 1.0
	get_tree().change_scene_to_file(path)

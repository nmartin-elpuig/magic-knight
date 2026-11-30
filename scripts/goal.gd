extends Area2D
## Meta del nivel: al tocarla pasa al siguiente nivel (o a la pantalla de victoria).

var _used := false


func _ready() -> void:
	body_entered.connect(_on_body_entered)


func _on_body_entered(_body: Node2D) -> void:
	if _used:
		return
	_used = true
	Audio.play_sfx("power_up")
	GameState.next_level.call_deferred()

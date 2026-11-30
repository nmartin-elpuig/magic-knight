extends Control


func _ready() -> void:
	$Center/VBox/AgainButton.pressed.connect(GameState.start_game)
	$Center/VBox/MenuButton.pressed.connect(GameState.go_to_menu)
	$Center/VBox/AgainButton.grab_focus()

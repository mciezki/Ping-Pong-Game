extends CanvasLayer

func _process(_delta: float) -> void:
	visible = !Main.isGameStarted


func _on_button_pressed() -> void:
	Main.start_game()

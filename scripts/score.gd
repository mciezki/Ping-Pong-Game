extends CanvasLayer
@onready var label: Label = $Interface/Label


func _process(_delta: float) -> void:
	visible = Main.hasAnyoneWon
	
	if Main.hasPlayerWon:
		label.text = 'Player Won!'
		label.add_theme_color_override("font_color", Color.DARK_GREEN)
	else:
		label.text = 'Enemy Won :('
		label.add_theme_color_override("font_color", Color.RED)


func _on_button_pressed() -> void:
	Main.start_game()

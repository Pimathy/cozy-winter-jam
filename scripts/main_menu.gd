extends Control

func _ready():
	%StartButton.grab_focus()

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_start_button_pressed() -> void:
	SceneManager.on_start_pressed()

func _on_options_button_pressed() -> void:
	SceneManager.on_options_pressed()
	

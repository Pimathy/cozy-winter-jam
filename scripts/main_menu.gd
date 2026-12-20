extends Control

func _ready():
	await get_tree().process_frame
	
	%StartButton.grab_focus()
	
	for btn in $MarginContainer/VBoxContainer/Buttons.get_children():
		btn.pivot_offset = btn.size / 2.0
		btn.mouse_entered.connect(_on_button_mouse_entered.bind(btn))
		btn.mouse_exited.connect(_on_button_mouse_exited.bind(btn))

func _on_quit_button_pressed() -> void:
	get_tree().quit()

func _on_start_button_pressed() -> void:
	SceneManager.on_start_pressed()

func _on_options_button_pressed() -> void:
	SceneManager.on_options_pressed()
	
func _on_button_mouse_entered(sender: Button) -> void:
	sender.scale = Vector2(1.1, 1.1)

func _on_button_mouse_exited(sender: Button) -> void:
	sender.scale = Vector2(1.0, 1.0)

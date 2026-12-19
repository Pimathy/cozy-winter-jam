extends Control

@onready var volume_slider = $CenterContainer/VBoxContainer/HBoxContainer/VolumeSlider
@onready var fullscreen_check = $CenterContainer/VBoxContainer/FullScreenCheck
@onready var back_btn = $CenterContainer/VBoxContainer/BackButton

func _ready():
	volume_slider.min_value = 0.0
	volume_slider.max_value = 1.0
	volume_slider.step = 0.05
	volume_slider.value = db_to_linear(AudioServer.get_bus_volume_db(0))
	volume_slider.value_changed.connect(_on_volume_changed)
	fullscreen_check.toggled.connect(_on_fullscreen_toggled)
	back_btn.pressed.connect(_on_back_pressed)
	
func _on_volume_changed(value: float):
	AudioServer.set_bus_volume_db(0, linear_to_db(value))

func _on_fullscreen_toggled(on: bool):
	if on:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	else:
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)

func _on_back_pressed():
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")

extends Control

@onready var start_btn = $MarginContainer/VBoxContainer/Buttons/StartButton
@onready var opt_btn = $MarginContainer/VBoxContainer/Buttons/OptionsButton
@onready var quit_btn = $MarginContainer/VBoxContainer/Buttons/QuitButton

@export var game_scene: PackedScene
@export var options_scene: PackedScene

func _ready():
	start_btn.pressed.connect(_on_start_pressed)
	opt_btn.pressed.connect(_on_options_pressed)
	quit_btn.pressed.connect(_on_quit_pressed)
	start_btn.grab_focus()
	
func _on_start_pressed():
	get_tree().change_scene_to_packed(game_scene)
	
func _on_options_pressed():
	get_tree().change_scene_to_packed(options_scene)

func _on_quit_pressed():
	get_tree().quit()

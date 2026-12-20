extends Node

const GAME_SCENE = preload("res://scenes/game.tscn")
const OPTIONS_SCENE = preload("res://scenes/options_menu.tscn")
const MAIN_MENU = preload("res://scenes/main_menu.tscn")

func on_start_pressed():
	get_tree().change_scene_to_packed(GAME_SCENE)
	AudioManager.music_player.stream_paused = true
	
func on_options_pressed():
	get_tree().change_scene_to_packed(OPTIONS_SCENE)

func on_menu_pressed():
	get_tree().change_scene_to_packed(MAIN_MENU)
	AudioManager.music_player.stream_paused = false

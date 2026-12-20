extends Node

var music_player: AudioStreamPlayer2D

func _ready():
	music_player = AudioStreamPlayer2D.new()
	add_child(music_player)
	
	music_player.stream = preload("res://assets/musics/main_menu_music.wav")
	music_player.play()

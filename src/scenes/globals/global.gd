## General Global autoload object
extends Node

func load_game(chart: Script, song: AudioStream) -> void:
	
	var game_packed: PackedScene = load("uid://bfwywweo1h3bc") as PackedScene
	var game = game_packed.instantiate()
	game.song_stream = song
	game.chart_script = chart
	
	get_tree().unload_current_scene()
	get_tree().change_scene_to_node(game)

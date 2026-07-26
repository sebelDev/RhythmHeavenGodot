## General Global autoload object
extends Node

func _ready() -> void:
	
	var file = FileAccess.open("res://assets/sprites/rvl_clappytrio/handclap.png", FileAccess.READ)
	var res = BRCAD.from_file(file)
	ResourceSaver.save(res, "res://handlclapp.tres")
	print("save")

func load_game(chart: Script, song: AudioStream) -> void:
	
	var game_packed: PackedScene = load("uid://bfwywweo1h3bc") as PackedScene
	var game = game_packed.instantiate()
	game.song_stream = song
	game.chart_script = chart
	
	get_tree().unload_current_scene()
	get_tree().change_scene_to_node(game)

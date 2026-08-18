## General Global autoload object
extends Node

var current_chart_script: Script
var current_song_stream: AudioStream

func _ready() -> void:
	
	'''
	var file = FileAccess.open("res://assets/sprites/ctr_lockstep/backbeat.bccad", FileAccess.READ)
	file.big_endian = false
	
	print("let's go")
	var buf = file.get_buffer(file.get_length())
	print("let's gooo")
	#var res = BCCAD.from_bytes(buf)
	#ResourceSaver.save(res, "res://random_bccad.tres")
	#print("save")
	'''


func load_game(chart: Script = null, song: AudioStream = null) -> void:
	
	$KetteiMiddle.play()
	
	var game_packed: PackedScene = load("uid://dm0fqcubj50vd") as PackedScene
	var game = game_packed.instantiate()
	
	if chart != null:
		current_chart_script = chart
	
	if song != null:
		current_song_stream = song
	
	get_tree().unload_current_scene()
	get_tree().change_scene_to_node(game)

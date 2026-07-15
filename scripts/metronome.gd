class_name Metronome extends Node

@export var song: AudioStreamPlayer

var beat: float = 0.0
var last_beat: float = 0.0

var tick: float = 0.0

func _process(_delta: float) -> void:
	
	var bpm = 130.0
	
	# 60 seconds in a minute
	# 142 beats in a minute
	# (142 / 60) beats in a second
	var spb = 60.0 / bpm
	
	var playback_position = song.get_playback_position() + AudioServer.get_time_since_last_mix()
	
	beat = playback_position / spb
	tick = floor(beat * 48.0)

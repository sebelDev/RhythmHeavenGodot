class_name Metronome extends Node

signal beat_passed

@export var song: AudioStreamPlayer
@export var wavmark: WAVMark

var bpm = 130.0

var beat: float = 0.0
var last_beat: float = 0.0

var tick: float = 0.0

var schedule: Dictionary[int, Array] = {}

## Delta of playback
var playback_position_delta: float

var last_playback_position: float
var playback_position: float
## Predicted
var next_playback_position: float

## Delta of process
var time_delta: float

## seconds per beat
func get_spb() -> float:
	
	return 60.0 / bpm


## Schedules the callable [param c] to be called on tick [param t]
func schedule_callable(t: int, c: Callable) -> void:
	
	schedule.get_or_add(t, []).append(c)


## Gets the playback position of the song with extra precision. Does not account for latency
func get_playback_position() -> float:
	
	last_playback_position = playback_position
	playback_position = song.get_playback_position()
	playback_position_delta = playback_position - last_playback_position
	
	next_playback_position = playback_position + playback_position_delta
	
	return playback_position


func _process(_delta: float) -> void:
	
	if song == null:
		return
	
	last_beat = beat
	
	if wavmark:
		bpm = wavmark.bpm
	
	# 60 seconds in a minute
	# 142 beats in a minute
	# (142 / 60) beats in a second
	var spb = get_spb()
	
	var current_playback_position = get_playback_position() + AudioServer.get_time_since_last_mix()
	
	beat = current_playback_position / spb
	tick = floor(beat * 48.0)
	
	if floor(beat) > floor(last_beat):
		beat_passed.emit()
	
	for t in schedule:
		if tick >= t:
			for c: Callable in schedule[t]:
				
				if c.is_valid():
					c.call()
			schedule.erase(t)

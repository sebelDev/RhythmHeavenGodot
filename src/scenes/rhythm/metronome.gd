class_name Metronome extends Node

@export var song: AudioStreamPlayer

var bpm = 130.0

var beat: float = 0.0
var last_beat: float = 0.0

var tick: float = 0.0

var schedule: Dictionary[int, Array] = {}

## seconds per beat
func get_spb() -> float:
	
	return 60.0 / bpm


## Schedules the callable [param c] to be called on tick [param t]
func schedule_callable(t: int, c: Callable) -> void:
	
	schedule.get_or_add(t, []).append(c)


func _process(_delta: float) -> void:
	
	if song == null:
		return
	
	# 60 seconds in a minute
	# 142 beats in a minute
	# (142 / 60) beats in a second
	var spb = get_spb()
	
	var playback_position = song.get_playback_position() + AudioServer.get_time_since_last_mix()
	
	beat = playback_position / spb
	tick = floor(beat * 48.0)
	
	for t in schedule:
		if tick >= t:
			for c: Callable in schedule[t]:
				
				if c.is_valid():
					c.call()
			schedule.erase(t)

## A node that calculates beats, ticks and all timing related stuff. Uses an [AudioStreamPlayer] node as a timing source.[br]
## This can also be used to schedule certain [Callable]s to be called on certain beats
class_name Metronome extends Node

## Emitted every beat
signal beat_passed

@export var song: AudioStreamPlayer
@export var wavmark: WAVMark

@onready var label: Label = $Label

var beat: float = 0.0
var last_beat: float = 0.0

var tick: float = 0.0

var schedule: Dictionary[int, Array] = {}

## Delta of playback
var _playback_position_delta: float

var _last_playback_position: float

var _playback_position: float

## Predicted
var _next_playback_position: float

## Delta of process
var time_delta: float

## Tick 24 becomes this. Set to 24 for no swing
var swing: int = 24

func get_bpm() -> float:
	
	return wavmark.get_last_tempo_change(beat).bpm


## Applies swing to a tick. Lossy due to the nature of integers.
func get_tick_swung(tick: int) -> int:
	
	var base_tick_beat = floor(tick / 48) * 48
	
	var offness = tick - base_tick_beat
	var swung_offness = offness
	
	# let swing = 32
	# 0 swung = 0
	# 24 swung = 32
	# 48 swung = 48
	
	if swung_offness < 24:
		swung_offness *= swing / 24
	elif swung_offness == 24:
		swung_offness = swing
	elif swung_offness > 24:
		swung_offness = swing + (offness - 24) / 24 * (48 - swing)
	
	#print(offness, " -> ", swung_offness)
	
	return base_tick_beat + swung_offness


## Removes swing from a tick. Lossy due to the nature of integers.
## IDK HOW TO DO THIS PROPERLY DON'T USE IT YET
func get_tick_unswung() -> int:
	
	var base_tick_beat = floor(tick / 48) * 48
	
	var swung_offness = tick - base_tick_beat
	var offness = swung_offness
	
	# let swing = 32
	# 0 = 0 swung
	# 32 = 24 swung
	# 48 = 48 swung
	
	if swung_offness < swing:
		offness /= swing / 24
	elif swung_offness == swing:
		offness = 24
	elif swung_offness > swing:
		offness = swing + (offness - 24) / 24 * (48 - swing)
	
	#print(offness, " -> ", swung_offness)
	
	return base_tick_beat + offness


## seconds per beat
func get_spb() -> float:
	
	return 60.0 / get_bpm()


## Schedules the callable [param c] to be called on tick [param t]
func schedule_callable(t: int, c: Callable, args: Array = []) -> void:
	
	if not args.is_empty():
		c = c.bindv(args)
	
	schedule.get_or_add(t, []).append(c)


## Gets the playback position of the song with extra precision. Does not account for latency
func get_playback_position() -> float:
	
	_last_playback_position = _playback_position
	_playback_position = song.get_playback_position()
	
	_playback_position_delta = _playback_position - _last_playback_position
	
	_next_playback_position = _playback_position + _playback_position_delta
	
	return _playback_position


func _process(_delta: float) -> void:
	
	if song == null:
		return
	
	last_beat = beat
	
	var bpm = 0.0
	var last_tempo_change: TempoChange
	
	if wavmark:
		last_tempo_change = wavmark.get_last_tempo_change(beat)
		bpm = last_tempo_change.bpm
	
	# 60 seconds in a minute
	# 142 beats in a minute
	# (142 / 60) beats in a second
	var spb = get_spb()
	
	var current_playback_position = get_playback_position() + AudioServer.get_time_since_last_mix()
	
	var tempo_change_i = wavmark.tempo_changes.find(last_tempo_change)
	var time_at_tempo_change = wavmark.get_time_at_tempo_change(tempo_change_i)
	beat = (current_playback_position - time_at_tempo_change) / spb
	beat += last_tempo_change.beat
	
	label.text = "BPM %s\nBeat %s" % [bpm, beat]
	tick = floor(beat * 48.0)
	
	if floor(beat) > floor(last_beat):
		beat_passed.emit()
	
	for t in schedule:
		if tick >= t:
			for c: Callable in schedule[t]:
				
				if c.is_valid():
					c.call()
			
			schedule.erase(t)

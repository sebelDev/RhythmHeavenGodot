extends Node

@onready var song: AudioStreamPlayer = $Song
@onready var beep: AudioStreamPlayer = $Beep

var last_beat := 0.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	var file = FileAccess.open("res://shooting_00.bccad", FileAccess.READ)
	
	print(file.get_length(), " yards to the goal")
	#print(file.get_buffer(file.get_length()))
	print(file.get_32())
	print(file.get_16())
	print(file.get_16())
	print(file.get_32())
	
	#print(file.file_exists("shooting_00.bccad"))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	
	var bpm = 130.0
	
	# 60 seconds in a minute
	# 142 beats in a minute
	# (142 / 60) beats in a second
	var spb = 60.0 / bpm
	
	var playback_position = song.get_playback_position() + AudioServer.get_time_since_last_mix()
	
	var beat: float = playback_position / spb
	var tick: int = floor(beat * 48.0)
	
	var was_beat = floor(beat) > floor(last_beat)
	if was_beat:
		beep.play()
		#print_rich("[color=green]tick ",tick,"[/color]")
	else:
		pass#print_rich("[color=black]tick ",tick,"[/color]")
	
	last_beat = beat

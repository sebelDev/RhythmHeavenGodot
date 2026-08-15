class_name XciDiscDog extends GameEngine

@onready var s_whistle_0: AudioStreamPlayer = $Sounds/Whistle0
@onready var s_whistle_1: AudioStreamPlayer = $Sounds/Whistle1
@onready var s_toss: AudioStreamPlayer = $Sounds/Toss

@onready var s_jump: AudioStreamPlayer = $Sounds/Jump

@onready var s_catch: AudioStreamPlayer = $Sounds/Catch
@onready var s_alright_0: AudioStreamPlayer = $Sounds/Alright0
@onready var s_alright_1: AudioStreamPlayer = $Sounds/Alright1

@onready var s_lost: AudioStreamPlayer = $Sounds/Lost


## Alright!
func cue_response(cue: InputTracker.Cue, _result: int) -> void:
	
	# Catch sound (X_ __)
	root.metronome.schedule_callable(cue.tick + 48, s_catch.play)
	
	# Alright! (_X X_)
	root.metronome.schedule_callable(cue.tick + 62, s_alright_0.play)
	root.metronome.schedule_callable(cue.tick + 96, s_alright_0.play)


func cue_miss(_cue: InputTracker.Cue) -> void:
	
	s_lost.play()


func whistle_cue(current_tick: int) -> void:
	
	s_whistle_0.play()
	root.metronome.schedule_callable(current_tick + 48, s_whistle_1.play)
	root.metronome.schedule_callable(current_tick + 96, s_toss.play)
	
	var cue = InputTracker.Cue.new(current_tick + 48 * 8, cue_response, cue_miss, self)
	root.input_tracker.cues.append(cue)


func _process(_delta: float) -> void:
	
	if Input.is_action_just_pressed("a"):
		
		s_jump.play()
		
		print(root.metronome.tick)

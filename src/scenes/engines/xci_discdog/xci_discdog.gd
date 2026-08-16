class_name XciDiscDog extends GameEngine

@onready var s_whistle_0: AudioStreamPlayer = $Sounds/Whistle0
@onready var s_whistle_1: AudioStreamPlayer = $Sounds/Whistle1
@onready var s_toss: AudioStreamPlayer = $Sounds/Toss

@onready var s_jump: AudioStreamPlayer = $Sounds/Jump

@onready var s_catch: AudioStreamPlayer = $Sounds/Catch
@onready var s_alright_0: AudioStreamPlayer = $Sounds/Alright0
@onready var s_alright_1: AudioStreamPlayer = $Sounds/Alright1

@onready var s_lost: AudioStreamPlayer = $Sounds/Lost
@onready var s_miss: AudioStreamPlayer = $Sounds/Miss


## Alright!
func cue_response(cue: InputTracker.Cue, result: int) -> void:
	
	@warning_ignore("narrowing_conversion")
	
	print(result)
	
	if abs(result) < 3:
		# Catch sound. Timed relative to the player's input
		root.metronome.schedule_callable(root.metronome.tick + 48, s_catch.play)
		
		# Alright! Timed relative to the beat
		root.metronome.schedule_callable(cue.tick + 72, s_alright_0.play)
		root.metronome.schedule_callable(cue.tick + 96, s_alright_1.play)
	else:
		
		# Miss :(
		root.metronome.schedule_callable(root.metronome.tick + 48, s_miss.play)


func cue_miss(cue: InputTracker.Cue) -> void:
	
	root.metronome.schedule_callable(cue.tick + 48, s_lost.play)


func whistle_cue(current_tick: int) -> void:
	
	s_whistle_0.play()
	root.metronome.schedule_callable(current_tick + 48, s_whistle_1.play)
	root.metronome.schedule_callable(current_tick + 96, s_toss.play)
	
	var cue = InputTracker.Cue.new(current_tick + 48 * 8, cue_response, cue_miss, self)
	root.input_tracker.cues.append(cue)


func _process(_delta: float) -> void:
	
	if Input.is_action_just_pressed("a"):
		
		s_jump.play()
		var responses = root.input_tracker.process_button_down(["a"])
		
		if responses.size() <= 0:
			AccuracyManager.perfect_loss.emit()

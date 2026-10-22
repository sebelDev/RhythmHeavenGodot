class_name XciGermAerobics extends GameEngine

var next_step: int = -1


func start_aerobics(current_tick: int) -> void:
	
	$Sounds/Okay0.play()
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Okay1.play)
	next_step = current_tick + 48


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		if cue.metadata.get("action") == "a":
			$Sounds/PlayerUp.play()
		else:
			$Sounds/PlayerDown.play()
		
	else:
		$Sounds/VoiceSlip.play()


func on_miss(cue) -> void:
	
	$Sounds/VoiceMiss.play()


func engine_process() -> void:
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		
		next_step += 48
		
		var cue = InputTracker.Cue.new(next_step, on_input, on_miss, self)
		cue.metadata = {}
		cue.metadata.set("action")
		root.input_tracker.cues.append(cue)


func engine_handle_inputs() -> void:
	
	if Input.is_action_just_pressed("a"):
		root.input_tracker.process_button("a")
	
	if Input.is_action_just_pressed("down"):
		root.input_tracker.process_button("down")

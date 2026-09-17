class_name NtrFillbots extends GameEngine


func multibutton_response(cue: InputTracker.Cue, result: int) -> void:
	
	$Clap.play()
	print(result)


func multibutton_miss(cue: InputTracker.Cue) -> void:
	
	$Miss.play()


func multibutton_fail(cue: InputTracker.Cue) -> void:
	
	$Boing.play()


func multibutton_test(current_tick: int) -> void:
	
	$Beep.play()
	root.metronome.schedule_callable(current_tick + 48, $Beep.play)
	
	var cue = InputTracker.Cue.new(current_tick + 96, multibutton_response, multibutton_miss, self, multibutton_fail, InputTracker.Cue.InputType.PRESS, ["a", "b"])
	root.input_tracker.cues.append(cue)


func engine_handle_inputs() -> void:
	
	if root.controller.is_action_just_pressed("a"):
		root.input_tracker.process_button("a")
	
	if root.controller.is_action_just_pressed("b"):
		root.input_tracker.process_button("b")

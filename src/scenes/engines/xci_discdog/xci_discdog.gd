class_name XciDiscDog extends GameEngine


func response(cue: InputTracker.Cue, result: int) -> void:
	print(result)
	if abs(result) < 3:
		root.input_tracker.accurate_input.emit(result)
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/Catch.play)
		
		root.metronome.schedule_callable(cue.tick + 72, $Sounds/Alright0.play)
		root.metronome.schedule_callable(cue.tick + 96, $Sounds/Alright1.play)
	else:
		root.input_tracker.perfect_loss.emit()
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/Miss.play)


func miss(cue: InputTracker.Cue) -> void:
	
	$Sounds/Passing.play()
	root.input_tracker.perfect_loss.emit()


func throw_disc(current_tick: int) -> void:
	
	# 0
	$Sounds/Whistle0.play()
	
	# 1
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Whistle1.play)
	
	# 1
	root.metronome.schedule_callable(current_tick + 96, $Sounds/Throw.play)
	
	# 2 (96 + 1)
	# 3 (96 + 2)
	# 4 3
	# 5 4
	# 6 (96 * 6) 5
	# 7 (96 * 6) 6
	var cue = InputTracker.Cue.new(current_tick + 48 * 8, response, miss, self, miss)
	root.input_tracker.cues.append(cue)


func engine_handle_inputs() -> void:
	
	if root.controller.is_action_just_pressed("a"):
		
		$Sounds/Jump.play()
		
		var responses = root.input_tracker.process_button_down("a")
		
		if responses.is_empty():
			root.input_tracker.perfect_loss.emit()
			print("Bro")

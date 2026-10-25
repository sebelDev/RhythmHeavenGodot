extends GameEngine


func on_punch_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		$Sounds/PotHit.play()
	else:
		root.input_tracker.perfect_loss.emit()
		$Sounds/Boing.play()


func on_punch_miss(cue: InputTracker.Cue) -> void:
	
	root.input_tracker.perfect_loss.emit()


func c_pot(current_tick: int) -> void:
	
	var cue = InputTracker.Cue.new(current_tick + 48, on_punch_response, on_punch_miss, self)
	root.input_tracker.cues.append(cue)
	
	$Sounds/Pot.play()


func engine_handle_inputs() -> void:
	
	if controller.is_touchscreen_just_pressed():
		
		var responses = root.input_tracker.process_button("touch", self)
		
		if responses.is_empty():
			$Sounds/PunchFree.play()
	
	
	if controller.is_touchscreen_just_flicked():
		
		var responses = root.input_tracker.process_button("flick", self)
		
		if responses.is_empty():
			$Sounds/PunchFree.play()

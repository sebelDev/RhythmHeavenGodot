class_name XciDiscDog extends GameEngine

## The next tick the player is allowed to jump.
var next_jump = 0.0

func response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		print("Alright!")
		
		root.input_tracker.accurate_input.emit(result)
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/Catch.play)
		
		root.metronome.schedule_callable(cue.tick + 72, $Sounds/Alright0.play)
		root.metronome.schedule_callable(cue.tick + 96, $Sounds/Alright1.play)
	else:
		
		print("Barely")
		
		root.input_tracker.perfect_loss.emit()
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/Miss.play)


func miss(cue: InputTracker.Cue) -> void:
	
	print("Missed disc :(")
	
	root.metronome.schedule_callable(cue.tick + 48, $Sounds/Passing.play)
	root.metronome.schedule_callable(cue.tick + 96, $Sounds/Lost.play)
	root.input_tracker.perfect_loss.emit()


func throw_disc(current_tick: int, growl := false) -> void:
	
	# -1
	$Sounds/Whistle0.play()
	
	# 0
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Whistle1.play)
	
	# 1
	root.metronome.schedule_callable(current_tick + 96, $Sounds/Throw.play)
	
	# 7
	var cue = InputTracker.Cue.new(current_tick + 48 * 8, response, miss, self, miss)
	cue.metadata = {"growl": growl}
	root.input_tracker.cues.append(cue)


func engine_handle_inputs() -> void:
	
	if root.controller.is_action_just_pressed("a") and next_jump <= root.metronome.tick:
		
		# Next jump is >>AFTER<< 4 beats
		next_jump = root.metronome.tick + 48 * 4
		
		var responses = root.input_tracker.process_button("a")
		
		if responses.is_empty():
			root.input_tracker.perfect_loss.emit()
			print("Unnecessary jump..")
		else:
			if responses[0].metadata.get("growl"):
				$Sounds/JumpGrowl.play()
				return
		
		$Sounds/Jump.play()

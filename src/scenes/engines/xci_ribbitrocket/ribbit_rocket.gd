class_name XciRibbitRocket extends GameEngine

## Jump cooldown.
var next_jump: int = 0


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		print("Nice!")
		$Sounds/JumpJust00_fj.play()
	else:
		print("Eh..")
		$Sounds/JumpSlip00_fj.play()
		root.input_tracker.perfect_loss.emit()


func on_miss(cue: InputTracker.Cue) -> void:
	
	print("...")
	root.input_tracker.perfect_loss.emit()
	$Sounds/JumpLate00_fj.play()


func c_spawn_frog(tick: int) -> void:
	
	var cue = InputTracker.Cue.new(tick + 192, on_input, on_miss, self)
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + 48, $Sounds/Move00_fj.play)
	root.metronome.schedule_callable(tick + 96, $Sounds/Move00_fj.play)
	root.metronome.schedule_callable(tick + 96, $Sounds/KaeruSign00_fj.play)
	
	root.metronome.schedule_callable(tick + 144, $Sounds/Move00_fj.play)
	root.metronome.schedule_callable(tick + 144, $Sounds/KaeruSign01_fj.play)
	
	root.metronome.schedule_callable(tick + 192, $Sounds/KaeruSign02_fj.play)


func c_spawn_tadpole(tick: int) -> void:
	
	pass


func engine_handle_inputs() -> void:
	
	if next_jump > root.metronome.tick:
		return
	
	if controller.is_action_just_pressed("a"):
		
		next_jump = root.metronome.tick + 24
		
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			print("Unnecessary jump.")
			$Sounds/Paddle00_fj.play()

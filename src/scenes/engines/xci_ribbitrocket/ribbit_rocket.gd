class_name XciRibbitRocket extends GameEngine

## Jump cooldown.
var next_jump: int = 0


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	# The cue object should have metadata as a dictionary with a "type" field with an integer value of 0 or 1.
	# 0 means frog, 1 means tadpole
	
	if abs(result) < 3:
		
		root.input_tracker.accurate_input.emit(result, cue.tick)
		print("Nice!")
		$Sounds/JumpJust00_fj.play()
		
		if cue.metadata.get("type") == 0:
			$Sounds/KaeruSign02_fj.play()
		if cue.metadata.get("type") == 1:
			$Sounds/OtamaSign02_fj.play()
		
	else:
		print("Eh..")
		$Sounds/JumpSlip00_fj.play()
		root.input_tracker.perfect_loss.emit()


func on_miss(cue: InputTracker.Cue) -> void:
	
	print("...")
	root.input_tracker.perfect_loss.emit()
	$Sounds/JumpLate00_fj.play()


## The input is 4 beats after [param tick].[br]
## The number [param starting_pad] is set to is the amount of sounds that will be skipped starting from the first.
func c_spawn_frog(tick: int, starting_pad: int = 0) -> void:
	
	var cue = InputTracker.Cue.new(tick + 192, on_input, on_miss, self)
	cue.metadata = {"type": 0}
	root.input_tracker.cues.append(cue)
	
	if starting_pad <= 0:
		$Sounds/Move00_fj.play()
	
	if starting_pad <= 1:
		root.metronome.schedule_callable(tick + 48, $Sounds/Move00_fj.play)
	
	if starting_pad <= 2:
		root.metronome.schedule_callable(tick + 96, $Sounds/Move00_fj.play)
		root.metronome.schedule_callable(tick + 96, $Sounds/KaeruSign00_fj.play)
	
	if starting_pad <= 3:
		root.metronome.schedule_callable(tick + 144, $Sounds/Move00_fj.play)
		root.metronome.schedule_callable(tick + 144, $Sounds/KaeruSign01_fj.play)


## Spawns a tadpole. Automatically places itself 24 swung ticks after [param tick].[br]
## Input is 4 beats and 24 swung ticks after [param tick].
func c_spawn_tadpole(tick: int, starting_pad: int = 0) -> void:
	
	var cue = InputTracker.Cue.new(root.metronome.get_tick_swung(tick + 192+24), on_input, on_miss, self)
	cue.metadata = {"type": 1}
	root.input_tracker.cues.append(cue)
	
	if starting_pad <= 0:
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 24), $Sounds/Move00_fj.play)
	
	if starting_pad <= 1:
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 72), $Sounds/Move00_fj.play)
	
	if starting_pad <= 2:
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 72 + 48), $Sounds/Move00_fj.play)
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 72 + 48), $Sounds/OtamaSign00_fj.play)
	
	if starting_pad <= 3:
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 72+96), $Sounds/Move00_fj.play)
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 72+96), $Sounds/OtamaSign01_fj.play)


func engine_handle_inputs() -> void:
	
	if next_jump > root.metronome.tick:
		return
	
	if controller.is_action_just_pressed("a"):
		
		next_jump = root.metronome.tick + 24
		
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			print("Unnecessary jump.")
			$Sounds/Paddle00_fj.play()

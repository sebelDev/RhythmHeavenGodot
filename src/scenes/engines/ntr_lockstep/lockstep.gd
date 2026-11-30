class_name NtrLockstep extends GameEngine

## Always set to 99 after making an input.[br]
## Set to 0 or 1 when missing
var player_lean_side: int = 0

var next_step: int = -1

## -1 means none. 0 means onbeat. 1 means offbeat.
var rhythm: int = -1


## Switches from the onbeat to the offbeat.
func c_switch_to_offbeat(current_tick: int, voice: int = 4) -> void:
	
	$Sounds/SwitchA1.play()
	root.metronome.schedule_callable(current_tick+48, $Sounds/SwitchA1.play)
	root.metronome.schedule_callable(current_tick+96, $Sounds/SwitchA1.play)
	root.metronome.schedule_callable(current_tick+144, $Sounds/SwitchA2.play)
	root.metronome.schedule_callable(current_tick+144+root.metronome.swing, $Sounds/SwitchA3.play)
	
	for i in voice:
		root.metronome.schedule_callable(current_tick+144+root.metronome.swing+48*(i+1), $Sounds/SwitchA4.play)
	
	# Create inputs
	if rhythm == 0:
		if next_step < current_tick:
			single_step()
		
		for i in 3:
			single_step()
	
	next_step = current_tick + 96 + root.metronome.swing
	rhythm = 1


## Switches from the onbeat to the offbeat.
func c_switch_to_onbeat(current_tick: int, voice: bool = true) -> void:
	
	$Sounds/SwitchB1.play()
	root.metronome.schedule_callable(current_tick+root.metronome.swing, $Sounds/SwitchB2.play)
	root.metronome.schedule_callable(current_tick+48, $Sounds/SwitchB1.play)
	root.metronome.schedule_callable(current_tick+48+root.metronome.swing, $Sounds/SwitchB2.play)
	
	# Create inputs
	if rhythm == 1:
		if next_step < current_tick:
			single_step()
		
		single_step()
	
	next_step = current_tick + 48
	rhythm = 0
	
	if voice:
		root.metronome.schedule_callable(current_tick + 96, $Sounds/SwitchA1.play)


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	var meta = cue.metadata as Dictionary
	
	if abs(result) < 3:
		root.input_tracker.accurate_input.emit(result, cue.tick)
		if meta.get("type") == 0:
			$Sounds/OnbeatHit.play()
		elif meta.get("type") == 1:
			$Sounds/OffbeatHit.play()
	else:
		$Sounds/Slip.play()


func on_miss(cue: InputTracker.Cue) -> void:
	
	var meta = cue.metadata as Dictionary
	
	if player_lean_side != meta.get("type"):
		
		$Sounds/Clap.play()
		root.input_tracker.perfect_loss.emit()
		player_lean_side = meta.get("type")


## Creates a single input and plays sounds.
func create_input(tick: int, type: int) -> InputTracker.Cue:
	
	if rhythm == 0:
		root.metronome.schedule_callable(tick, $Sounds/OnbeatStepHigh.play)
	elif rhythm == 1:
		root.metronome.schedule_callable(tick, $Sounds/OffbeatStepHigh.play)
	
	var cue = InputTracker.Cue.new(tick, on_input, on_miss, self)
	cue.metadata = {"type": type}
	root.input_tracker.cues.append(cue)
	
	return cue


func single_step() -> void:
	
	var input_tick = next_step + 48
	
	create_input(input_tick, rhythm)
	
	next_step = input_tick


func engine_process() -> void:
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		single_step()


func engine_handle_inputs() -> void:
	
	if controller.is_touchscreen_just_pressed():
		
		player_lean_side = 99
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			print("Unnecessary step.")
			$Sounds/Boing.play()
			root.input_tracker.perfect_loss.emit()

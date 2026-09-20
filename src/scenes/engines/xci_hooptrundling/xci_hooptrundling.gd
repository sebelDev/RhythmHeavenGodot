class_name XciHoopTrundling extends GameEngine

var bubbles = [false, false, false, false]

## The next tick the player is allowed to jump
var next_jump := 0

func play_vocal(i: int) -> void:
	
	if bubbles.get(i) == true:
		return
	
	$Sounds/JumpCom00.play()
	get_node("Sounds/Voice" + str(i)).play()


func spawn_hoop(tick: int) -> void:
	
	$Sounds/RingPassing.play()
	
	var cue = InputTracker.Cue.new(root.metronome.get_tick_swung(tick+48*3), jump_response, jump_miss, self, jump_miss)
	cue.label = "HoopTrundlingJump"
	root.input_tracker.cues.append(cue)
	
	for i in 4:
		var t = root.metronome.get_tick_swung(tick+48 + i*24)
		root.metronome.schedule_callable(t, play_vocal.bind(i))


func jump_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		print("Po!")
		
		$Sounds/JumpJust00.play()
		$Sounds/Voice5.play()
		
	else:
		print("*AHEM*")
		$Sounds/JumpFree.play()
		root.metronome.schedule_callable(root.metronome.get_tick_swung(cue.tick + 24), $Sounds/TouchVoice.play)
		root.metronome.schedule_callable(root.metronome.get_tick_swung(cue.tick + 24), $Sounds/Touch.play)


func jump_miss(cue: InputTracker.Cue) -> void:
	
	$Sounds/Miss.play()
	$Sounds/MissVoice.play()


func engine_handle_inputs() -> void:
	
	if root.metronome.tick < next_jump:
		return
	
	if root.controller.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button("a")
		
		# Almost half a beat
		next_jump = root.metronome.tick + 20
		
		if responses.is_empty():
			print("Unnecessary jump. >:(")
			$Sounds/JumpFree.play()

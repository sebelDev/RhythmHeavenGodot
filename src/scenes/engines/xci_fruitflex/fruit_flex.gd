class_name XciFruitFlex extends GameEngine


func on_flex(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		if cue.metadata.get("i") == 0:
			$Sounds/JustA00.play()
		else:
			$Sounds/JustA01.play()
			
	else:
		
		print("Good thing there's a mat on the floor!")
		$Sounds/Slip.play()
		root.input_tracker.perfect_loss.emit()
		
		if cue.metadata.get("next") != null:
			root.input_tracker.cues.erase(cue.metadata.get("next"))


func on_miss(cue: InputTracker.Cue) -> void:
	
	$Sounds/Lost.play()
	root.input_tracker.perfect_loss.emit()
	print("Oop")
	
	if cue.metadata.get("next") != null:
		root.input_tracker.cues.erase(cue.metadata.get("next"))


func c_apple(tick: int, green: bool = false) -> void:
	
	root.metronome.schedule_callable(tick + 36, $Sounds/SignA.play)
	root.metronome.schedule_callable(tick + 36, $Sounds/VoiceSignA00.play)
	
	root.metronome.schedule_callable(tick + 48, $Sounds/SignA.play)
	root.metronome.schedule_callable(tick + 48, $Sounds/VoiceSignA01.play)
	
	var cue_0 = InputTracker.Cue.new(tick + 96, on_flex, on_miss, self)
	cue_0.metadata = {"i": 0}
	cue_0.label = "Flex0"
	
	var cue_1 = InputTracker.Cue.new(tick + 144, on_flex, on_miss, self)
	cue_1.metadata = {"i": 1, "next": null}
	cue_1.label = "Flex1"
	
	cue_0.metadata.set("next", cue_1)
	
	root.input_tracker.cues.append(cue_0)
	root.input_tracker.cues.append(cue_1)


func c_lemon(tick: int) -> void:
	
	root.metronome.schedule_callable(tick + 24, $Sounds/SignB.play)
	root.metronome.schedule_callable(tick + 24, $Sounds/VoiceSignB00.play)
	
	root.metronome.schedule_callable(tick + 48, $Sounds/SignB.play)
	root.metronome.schedule_callable(tick + 48, $Sounds/VoiceSignB01.play)
	
	var cue_0 = InputTracker.Cue.new(tick + 96, on_flex, on_miss, self)
	cue_0.metadata = {"i": 0}
	cue_0.label = "Flex0"
	
	var cue_1 = InputTracker.Cue.new(tick + 96 + 36, on_flex, on_miss, self)
	cue_1.metadata = {"i": 1, "next": null}
	cue_1.label = "Flex1"
	
	cue_0.metadata.set("next", cue_1)
	
	root.input_tracker.cues.append(cue_0)
	root.input_tracker.cues.append(cue_1)


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			$Sounds/Air.play()
			print("Unnecessary flex.")
			root.input_tracker.perfect_loss.emit()

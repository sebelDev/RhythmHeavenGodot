class_name RvlDoubleDate extends GameEngine


func response(cue: InputTracker.Cue, result: int) -> void:
	
	print("Kicked!")
	
	if cue.metadata == "Soccerball" or cue.metadata == "Basketball":
		$Sounds/Kick.play()


func miss(cue: InputTracker.Cue) -> void:
	
	print('Miss')
	$Sounds/WeaselsCower.play()


## Soccer ball cue. Sound effect is one beat after the given tick, and the input is 2 beats after.
## For remix purposes tick can be set earlier
func c_soccerball(tick: int) -> int:
	
	var cue = InputTracker.Cue.new(tick + 96, response, miss, self, miss)
	cue.metadata = "Soccerball"
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + 48, $Sounds/Ball0.play)
	
	return cue.tick


## Basketball cue. Sound effect is one beat after the given beat, and the input is 2 beats after.
## This one does NOT support swing and is timed with hardcoded values
func c_basketball(tick: int) -> int:
	
	var cue = InputTracker.Cue.new(tick + 96, response, miss, self, miss)
	cue.metadata = "Basketball"
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + 48, $Sounds/Basketball0.play)
	root.metronome.schedule_callable(tick + 84, $Sounds/Basketball1.play)
	
	return cue.tick


func engine_handle_inputs() -> void:
	
	if root.controller.is_action_just_pressed("a"):
		
		var cues = root.input_tracker.process_button("a", self)
		
		if cues.is_empty():
			$Sounds/Swing.play()

class_name RvlDoubleDate extends GameEngine

'''
Double Date

TODO:
	- [ ] Practice
		- [ ] Single weasel and boy and football kicker guy
	- [ ] Prequel features
		- [x] Soccer ball
		- [x] Basketball
		- [x] Football
	
	- [ ] All sound effects timed and pitched correctly
	- [ ] Proper, accurate visuals
	
	- [x] Perfect loss signals
	- [x] Accurate input signals
'''


## Cooldown for kicking. If the current tick is below this value, the player cannot kick
var next_kick := 0


func response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) > 2:
		print("Nope.")
		$Sounds/Boing.play()
		$Sounds/Crack.play()
		root.input_tracker.perfect_loss.emit()
		return
	
	print("Kicked!")
	
	root.input_tracker.accurate_input.emit(result)
	$Sounds/Kick.play()
	
	#if cue.metadata.get("type") == "Soccerball" or cue.metadata.get("type") == "Basketball":
	if cue.metadata.get("type") == "Football":
		$Sounds/KickFootball.play()
	else:
		$Sounds/Impact.play()


func miss(cue: InputTracker.Cue) -> void:
	
	print('Miss')
	$Sounds/WeaselsCower.play()


## Soccer ball cue. Sound effect is one beat after the given tick, and the input is 2 beats after.
## For remix purposes tick can be set earlier
func c_soccerball(tick: int) -> int:
	
	print('Spawning soccer ball')
	
	var cue = InputTracker.Cue.new(tick + 96, response, miss, self, miss)
	cue.metadata = {"type": "Soccerball"}
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + 48, $Sounds/Ball0.play)
	
	return cue.tick


## Basketball cue. Sound effect is one beat after the given beat, and the input is 2 beats after.
## This one does NOT support swing and is timed with hardcoded values
func c_basketball(tick: int) -> int:
	
	print('Spawning basketball')
	
	var cue = InputTracker.Cue.new(tick + 96, response, miss, self, miss)
	cue.metadata = {"type": "Basketball"}
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + 48, $Sounds/Basketball0.play)
	root.metronome.schedule_callable(tick + 84, $Sounds/Basketball0.play)
	
	return cue.tick


## Football cue. UNAFFECTED by swing.
func c_football(tick: int) -> int:
	
	print('Spawning football')
	
	var cue = InputTracker.Cue.new(tick + 144, response, miss, self, miss)
	cue.metadata = {"type": "Football"}
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick + 144-72, $Sounds/Football0.play)
	root.metronome.schedule_callable(tick + 144-36, $Sounds/Football0.play)
	
	return cue.tick


func engine_handle_inputs() -> void:
	
	if next_kick > root.metronome.tick:
		return
	
	if controller.is_action_just_pressed("a"):
		
		next_kick = root.metronome.tick + 12
		var cues = root.input_tracker.process_button("a", self)
		
		if cues.is_empty():
			$Sounds/Swing.play()

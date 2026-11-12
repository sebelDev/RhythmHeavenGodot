## Disc Dog from Rhythm Heaven Groove
class_name XciDiscDog extends GameEngine

'''
Disc Dog

TODO:
	- [ ] Prequel features
		- [x] Disc throw
			- [ ] Variable throw lengths
		- [x] Countdown (practice, remix 1)
		- [ ] FADING countdown (remix 1, disc dog 2)
	- [ ] Sequel features
		- [ ] Background change
		- [ ] Green/yellow disc (visual thing)
	
	- [ ] All sound effects timed and pitched correctly
	- [ ] Proper, accurate visuals
	
	- [x] Perfect loss signals
	- [x] Accurate input signals
'''

## The next tick the player is allowed to jump.
var next_jump = 0.0

## The function for meeting the timing window of the jump.
func response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		print("Alright!")
		
		root.input_tracker.accurate_input.emit(result, cue.tick)
		
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/Catch.play)
		
		# Alright!
		root.metronome.schedule_callable(root.metronome.get_tick_swung(cue.tick + 72), $Sounds/Alright0.play)
		# Made 8 ticks early regardless of swing because the audio clip is a bit delayed
		root.metronome.schedule_callable(root.metronome.get_tick_swung(cue.tick + 96) - 8, $Sounds/Alright1.play)
	else:
		
		print("Barely")
		
		root.input_tracker.perfect_loss.emit()
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/Miss.play)


## The function for missing a disc.
func miss(cue: InputTracker.Cue) -> void:
	
	print("Missed disc :(")
	root.input_tracker.perfect_loss.emit()
	
	# Play passing and lost sound effects after
	root.metronome.schedule_callable(cue.tick + 48, $Sounds/Passing.play)
	root.metronome.schedule_callable(cue.tick + 96, $Sounds/Lost.play)


## Throws a disc. Returns the tick the player should input for convenience
func c_throw_disc(current_tick: int, growl := false) -> int:
	
	var catch_tick = current_tick + 48 * 8
	
	# -1
	$Sounds/Whistle0.play()
	
	# 0
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Whistle1.play)
	
	# 1
	root.metronome.schedule_callable(current_tick + 96, $Sounds/Throw.play)
	
	# 7
	var cue = InputTracker.Cue.new(catch_tick, response, miss, self)
	cue.metadata = {"growl": growl}
	root.input_tracker.cues.append(cue)
	
	return catch_tick

# Starts a countdown 2 beats after the set tick
func countdown(tick: int) -> void:
	
	for i in 7:
		var sound
		
		if i < 6:
			sound = $Sounds/Count0
		else:
			sound = $Sounds/Count1
		
		var t = tick + 48*(i+2)
		root.metronome.schedule_callable(t, sound.play)
		root.metronome.schedule_callable(t, $Label.set.bind("text", str(i + 1)))


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a") and next_jump <= root.metronome.tick:
		
		# Next jump is >>AFTER<< 4 beats
		next_jump = root.metronome.tick + 48 * 4
		
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			root.input_tracker.mash += 1
			root.input_tracker.perfect_loss.emit()
			print("Unnecessary jump..")
		else:
			var cue = responses.get(0)
			
			if cue.engine == self:
				if cue.metadata != null and cue.metadata.get("growl"):
					$Sounds/JumpGrowl.play()
					return
		
		$Sounds/Jump.play()

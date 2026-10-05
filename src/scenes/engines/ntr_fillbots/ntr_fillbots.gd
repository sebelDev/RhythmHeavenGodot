## Fillbots from Rhythm Heaven Gold/DS
class_name NtrFillbots extends GameEngine

'''
Fillbots (DS version)

TODO:
	- [x] Prequel features (sound effects + input handling)
		- [x] Regular fillbots
		- [x] Large fillbots
	- [ ] Sequel features
		- [ ] Small fillbots
		- [ ] Blackout
	
	- [ ] All sound effects timed and pitched correctly
	- [ ] Proper, accurate visuals
	
	- [ ] Perfect loss signals
	- [ ] Accurate input signals

'''

const FILLBOT_TYPE_NORMAL = 4
const FILLBOT_TYPE_BIG = 7

## The tick the player will release the button. Used for pitching the fill loop sound
var hold_tick := 0
var next_release_tick := 0

var filler_down := false


func ding_if_button_down() -> void:
	
	if controller.is_action_pressed("a"):
		
		$Sounds/Ding.play()


## The response to holding an input
func hold_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		root.input_tracker.accurate_input.emit(result)
		
		$Sounds/FillLoop.play()
		ding_if_button_down()
		
		if cue.metadata.get("type") == FILLBOT_TYPE_NORMAL:
			
			
			next_release_tick = cue.tick + 48*3
			var release = InputTracker.Cue.new(next_release_tick, release_response, release_missed, self, release_missed, InputTracker.Cue.InputType.RELEASE, ["a"], true)
			root.input_tracker.cues.append(release)
			
			root.metronome.schedule_callable(cue.tick + 48, ding_if_button_down)
			root.metronome.schedule_callable(cue.tick + 96, ding_if_button_down)
			
		if cue.metadata.get("type") == FILLBOT_TYPE_BIG:
			
			next_release_tick = cue.tick + 48*7
			var release = InputTracker.Cue.new(next_release_tick, release_response, release_missed, self, release_missed, InputTracker.Cue.InputType.RELEASE, ["a"], true)
			root.input_tracker.cues.append(release)
			
			for i in 6:
				root.metronome.schedule_callable(cue.tick + 48*(i+1), ding_if_button_down)
	
	else:
		
		print('Nope')
		root.input_tracker.perfect_loss.emit()


func hold_missed(cue: InputTracker.Cue) -> void:
	
	print('Fillbot was completely missed')
	root.input_tracker.perfect_loss.emit()


func release_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		root.input_tracker.accurate_input.emit(result)
		
		print("Nice!")
		$Sounds/Pop.play()
		
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/OK.play)
	
	else:
		
		print('Release input slip')
		root.input_tracker.perfect_loss.emit()
		
		root.metronome.schedule_callable(root.metronome.tick + 12, $Sounds/Buzz.play)


#5  and ahdfl
func release_missed(cue: InputTracker.Cue) -> void:
	
	print("STOP YOU'RE FILLING IT TOO MUCH!!!")
	
	$Sounds/FillLoop.stop()
	
	root.metronome.schedule_callable(cue.tick + 72, $Sounds/Explosion.play)
	root.input_tracker.perfect_loss.emit()


## The first build sound plays one beat after this is called. Type 4. Returns the tick it should be released
func spawn_robot(current_tick: int) -> int:

	print("Spawning robot")
	
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Build.play)
	root.metronome.schedule_callable(current_tick + 96, $Sounds/Build.play)
	root.metronome.schedule_callable(current_tick + 144, $Sounds/Build.play)
	
	hold_tick = current_tick + 240
	
	var cue = InputTracker.Cue.new(hold_tick, hold_response, hold_missed, self, hold_missed)
	cue.label = "NormalFillbotHold"
	cue.metadata = {"type": FILLBOT_TYPE_NORMAL}
	
	root.input_tracker.cues.append(cue)
	
	return cue.tick + 48*3


## The first build sound plays one beat after this is called. Type 4
func spawn_big_robot(current_tick: int) -> int:

	print("Spawning robot")
	
	root.metronome.schedule_callable(current_tick + 48, $Sounds/BuildBig.play)
	root.metronome.schedule_callable(current_tick + 96, $Sounds/BuildBig.play)
	root.metronome.schedule_callable(current_tick + 144, $Sounds/BuildBig.play)
	
	hold_tick = current_tick + 240
	
	var cue = InputTracker.Cue.new(hold_tick, hold_response, hold_missed, self, hold_missed)
	cue.label = "BigFillbotHold"
	cue.metadata = {"type": FILLBOT_TYPE_BIG}
	
	root.input_tracker.cues.append(cue)
	
	return cue.tick + 48*7


func engine_handle_inputs() -> void:
	
	# Hold
	if controller.is_action_pressed("a") and not filler_down:
		
		filler_down = true
		$Sounds/Lower.play()
		
		var responses = root.input_tracker.process_button("a")
		
		if responses.is_empty():
			print("Unnecessary fill.")
			root.input_tracker.perfect_loss.emit()
			
	# Release
	elif filler_down and not controller.is_action_pressed("a"):
		
		filler_down = false
		$Sounds/Hiss.play()
		
		if $Sounds/FillLoop.playing:
			$Sounds/FillLoop.stop()
		
		var responses = root.input_tracker.process_button("a", self, InputTracker.Cue.InputType.RELEASE)


func engine_process() -> void:
	
	if next_release_tick >= root.metronome.tick:
		
		var fill_percentage = (root.metronome.tick - hold_tick) / (next_release_tick - hold_tick)
		$Sounds/FillLoop.pitch_scale = 0.5 + fill_percentage*0.75

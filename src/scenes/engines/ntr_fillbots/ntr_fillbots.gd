class_name NtrFillbots extends GameEngine

const FILLBOT_TYPE_NORMAL = 4

## The tick the player will release the button. Used for pitching the fill loop sound
var hold_tick := 0
var next_release_tick := 0


func ding_if_button_down() -> void:
	
	if root.controller.is_action_pressed("a"):
		
		$Sounds/Ding.play()


## The response to holding an input
func hold_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		if cue.metadata == FILLBOT_TYPE_NORMAL:
			
			$Sounds/FillLoop.play()
			
			next_release_tick = cue.tick + 48*3
			var release = InputTracker.Cue.new(next_release_tick, release_response, release_missed, self, release_missed, InputTracker.Cue.InputType.RELEASE, ["a"], true)
			root.input_tracker.cues.append(release)
			
			ding_if_button_down()
			root.metronome.schedule_callable(cue.tick + 48, ding_if_button_down)
			root.metronome.schedule_callable(cue.tick + 96, ding_if_button_down)
	
	else:
		
		print('Nope')
		root.input_tracker.perfect_loss.emit()


func hold_missed(cue: InputTracker.Cue) -> void:
	
	print('Fillbot was completely missed')
	root.input_tracker.perfect_loss.emit()


func release_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		print("Nice!")
		$Sounds/Pop.play()
		
		root.metronome.schedule_callable(cue.tick + 48, $Sounds/OK.play)
	
	else:
		
		print('Release input missed')
		root.input_tracker.perfect_loss.emit()
		
		root.metronome.schedule_callable(root.metronome.tick + 12, $Sounds/Buzz.play)


#5  and ahdfl
func release_missed(cue: InputTracker.Cue) -> void:
	
	print("STOP YOU'RE FILLING IT TOO MUCH!!!")
	
	$Sounds/FillLoop.stop()
	
	root.metronome.schedule_callable(cue.tick + 72, $Sounds/Explosion.play)
	root.input_tracker.perfect_loss.emit()


## The first build sound plays one beat after this is called
func spawn_robot(current_tick: int, type: int) -> void:
	
	# Normal fillbot
	if type == FILLBOT_TYPE_NORMAL:
		
		print("Spawning robot")
		
		root.metronome.schedule_callable(current_tick + 48, $Sounds/Build.play)
		root.metronome.schedule_callable(current_tick + 96, $Sounds/Build.play)
		root.metronome.schedule_callable(current_tick + 144, $Sounds/Build.play)
		
		hold_tick = current_tick + 240
		
		var cue = InputTracker.Cue.new(hold_tick, hold_response, hold_missed, self, hold_missed)
		cue.label = "NormalFillbotHold"
		cue.metadata = type
		
		root.input_tracker.cues.append(cue)


func engine_handle_inputs() -> void:
	
	if root.controller.is_action_just_pressed("a"):
		
		$Sounds/Lower.play()
		
		var responses = root.input_tracker.process_button("a")
		
		if responses.is_empty():
			print("Unnecessary fill.")
			root.input_tracker.perfect_loss.emit()
	
	
	if root.controller.is_action_just_released("a"):
		
		$Sounds/Hiss.play()
		
		if $Sounds/FillLoop.playing:
			$Sounds/FillLoop.stop()
		
		var responses = root.input_tracker.process_button("a", self, InputTracker.Cue.InputType.RELEASE)


func engine_process() -> void:
	
	if next_release_tick >= root.metronome.tick:
		
		var fill_percentage = (root.metronome.tick - hold_tick) / (next_release_tick - hold_tick)
		$Sounds/FillLoop.pitch_scale = 0.5 + fill_percentage*0.75

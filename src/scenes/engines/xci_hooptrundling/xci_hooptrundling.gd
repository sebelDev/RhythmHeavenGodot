## Hoop Trundling from Rhythm Heaven Groove
class_name XciHoopTrundling extends GameEngine

'''
Hoop Trundling

TODO:
	- [ ] Practice
		- [ ] Running alone
	- [ ] Prequel features
		- [x] Basic Hoop cue
		- [ ] Iris visual distraction
	- [ ] Sequel features
		- [x] Bubble hoop cue
	- [ ] Cast of characters different sound effects
	
	- [x] All sound effects timed and pitched correctly
	- [ ] Proper, accurate visuals
	
	- [x] Perfect loss signals
	- [x] Accurate input signals
'''

## Which trundlorbs (excluding the player's) are currently bubbles and won't make sound. 
## A value of [code]false[/code] indicates no bubble, a value of [code]true[/code] indicates bubble
var bubbles = [false, false, false, false]

## The next tick the player is allowed to jump
var next_jump := 0

## Plays the vocal sound for one trundlorb.
## [param i] starts at [code]0[/code].
func play_vocal(i: int) -> void:
	
	if bubbles.get(i) == true:
		return
	
	get_node("Sounds/JumpCom00").play()
	get_node("Sounds/Voice" + str(i)).play()


## Plays the animation for a trundlorb turning in or out of bubbledness.
func set_bubble(i: int, bubble: bool) -> void:
	
	bubbles.set(i, bubble)


## [b]CUE FUNCTION FOR CHARTING[/b] [br]
## Spawns a hoop. The input is 3 beats after [param tick]. Pa pi pu pe po!
func spawn_hoop(tick: int, bubble_state: Array[bool] = []) -> void:
	
	$Sounds/RingPassing.play()
	
	var cue = InputTracker.Cue.new(root.metronome.get_tick_swung(tick+48*3), jump_response, jump_miss, self, jump_miss)
	cue.label = "Hoop"
	root.input_tracker.cues.append(cue)
	
	for i in 4:
		var t = root.metronome.get_tick_swung(tick+48 + i*24)
		root.metronome.schedule_callable(t, play_vocal.bind(i))
		
		var bubble = bubble_state.get(i)
		if bubble != null:
			root.metronome.schedule_callable(t, set_bubble.bind(i, bubble))


## What happens when the player meets the timing window of a hoop input
func jump_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		print("Po!")
		
		$Sounds/JumpJust00.play()
		$Sounds/Voice5.play()
		
		root.input_tracker.accurate_input.emit(result)
		
	else:
		
		print("*AHEM*")
		$Sounds/JumpFree.play()
		root.metronome.schedule_callable(root.metronome.get_tick_swung(cue.tick + 24), $Sounds/TouchVoice.play)
		root.metronome.schedule_callable(root.metronome.get_tick_swung(cue.tick + 24), $Sounds/Touch.play)
		
		root.input_tracker.perfect_loss.emit()


func jump_miss(cue: InputTracker.Cue) -> void:
	
	$Sounds/Miss.play()
	$Sounds/MissVoice.play()
	
	root.input_tracker.perfect_loss.emit()


func engine_handle_inputs() -> void:
	
	# Jump cooldown
	if root.metronome.tick < next_jump:
		return
	
	if controller.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button("a")
		
		# Almost half a beat
		next_jump = root.metronome.tick + 20
		
		if responses.is_empty():
			print("Unnecessary jump. >:(")
			$Sounds/JumpFree.play()
			root.input_tracker.mash += 1
			root.input_tracker.perfect_loss.emit()

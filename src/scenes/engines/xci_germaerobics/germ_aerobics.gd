## This engine works in "steps" to automatically create inputs without repeatedly calling functions in charting.[br]
## Steps typically progress by themselves, however certain functions can force them to happen earlier to modify step-related parameters without unfairly stopping/starting inputs.
class_name XciGermAerobics extends GameEngine

var step_i: int = 0
var next_step: int = -1
var stop_step: int = -1
var step_up := true

## -1 means no rhythm. 0 means regular rhythm. 1 means slow
var rhythm: int = -1

var player_up := false
var other_germs_up := false

## Starts regular aerobics (rhythm [code]0[/code]). Input every beat. Okay![br]
## Cancels slow rhythm.
func c_start_aerobics(current_tick: int) -> void:
	
	print('OKAY!')
	
	$Sounds/Okay0.play()
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Okay1.play)
	
	# 1 input on "kay!" during the slow rhythm
	if rhythm == 1:
		single_step()
	
	# Change the step-related variables after doing the slow rhythm step in advance
	next_step = current_tick + 48
	rhythm = 0
	step_i = 0


## Starts slow aerobics (rhythm [code]1[/code]). Input every other beat.[br]
## Cancels regular rhythm.
## Un, deux, trois, quatre!
func c_start_slow_aerobics(current_tick: int) -> void:
	
	print("Un, deux, trois, quatre!")
	
	$Sounds/SlowCue0.play()
	root.metronome.schedule_callable(current_tick + 48, $Sounds/SlowCue1.play)
	root.metronome.schedule_callable(current_tick + 96, $Sounds/SlowCue2.play)
	root.metronome.schedule_callable(current_tick + 144, $Sounds/SlowCue3.play)
	
	root.metronome.schedule_callable(current_tick + 240, $Sounds/SirenWhistle.play)
	
	# 4 inputs in the regular rhythm while this cue is being called.
	if rhythm == 0:
		for i in 3:
			single_step()
	
	# Change the step-related variables after doing the 4 regular rhythm steps in advance
	next_step = current_tick + 192
	rhythm = 1
	step_i = 0


## Starts the countout and no inputs will be made after the cue. Cancels regular and slow rhythms.[br]
## If no rhythm is currently happening, an input will be created to be pressed 3 beats after [param current_tick].
## 3, 2, 1, hey![br]
func c_stop_aerobics(current_tick: int) -> void:
	
	print("3, 2, 1, hey!")
	$Sounds/Countout0.play()
	root.metronome.schedule_callable(current_tick + 48, $Sounds/Countout1.play)
	root.metronome.schedule_callable(current_tick + 96, $Sounds/Countout2.play)
	root.metronome.schedule_callable(current_tick + 144, $Sounds/Countout3.play)
	stop_step = current_tick + 144
	
	if rhythm == -1:
		create_input(stop_step, step_up)
		step_up = not step_up


## Istanbul!
func c_fast(current_tick: int) -> void:
	
	print("ISTANBUL!")
	
	# Input on "bul!"
	if rhythm == 0:
		single_step()
		next_step = current_tick + 144
	elif rhythm == 1:
		single_step()
		next_step = current_tick + 144
		root.metronome.schedule_callable(current_tick + 144, $Sounds/SirenWhistle.play)
	
	$Sounds/FastCue0.play()
	root.metronome.schedule_callable(root.metronome.get_tick_swung(current_tick + 24), $Sounds/FastCue1.play)
	root.metronome.schedule_callable(current_tick + 48, $Sounds/FastCue2.play)
	
	create_input(current_tick + 96, step_up)
	create_input(root.metronome.get_tick_swung(current_tick + 120), not step_up)
	create_input(current_tick + 144, step_up)
	step_up = not step_up


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		
		if cue.metadata.get("up"):
			$Sounds/PlayerUp.play()
		else:
			$Sounds/PlayerDown.play()
		
	else:
		print("Eek!")
		root.input_tracker.perfect_loss.emit()
		$Sounds/VoiceSlip.play()


func on_miss(cue) -> void:
	
	if other_germs_up != player_up:
		root.input_tracker.perfect_loss.emit()
		$Sounds/VoiceMiss.play()


func create_input(tick: int, up: bool) -> void:
	
	root.input_tracker.remove_cues_at(tick, self)
	
	var action
	var label
	if up:
		action = "a"
		label = "Stretch"
		root.metronome.schedule_callable(tick, $Sounds/FriendsDown.play)
	else:
		action = "down"
		label = "Squat"
		root.metronome.schedule_callable(tick, $Sounds/FriendsUp.play)
	
	root.metronome.schedule_callable(tick, set, ["other_germs_up", up])
	
	var cue = InputTracker.Cue.new(tick, on_input, on_miss, self, InputTracker.Cue.InputType.PRESS, [action])
	cue.metadata = {}
	cue.metadata.set("up", up)
	cue.label = label
	
	root.input_tracker.cues.append(cue)


## Adds inputs according to the current rhythm.[br]
## A "step" happens
func single_step() -> void:
	
	step_i += 1
	next_step += 48
	
	if rhythm == 1 and step_i % 2 == 0:
		#print('Not making input.')
		return
	
	create_input(next_step, step_up)
	
	step_up = not step_up
	
	if next_step == stop_step:
		next_step = -1
		stop_step = -1
		rhythm = -1


func engine_process() -> void:
	
	$Refernece.flip_v = other_germs_up
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		single_step()


func engine_handle_inputs() -> void:
	
	if Input.is_action_just_pressed("a") and not player_up:
		player_up = true
		var responses = root.input_tracker.process_button("a")
		
		if responses.is_empty():
			if player_up == other_germs_up:
				$Sounds/PlayerUp.play()
			else:
				root.input_tracker.perfect_loss.emit()
				$Sounds/VoiceFree.play()
	
	if Input.is_action_just_pressed("down") and player_up:
		player_up = false
		var responses = root.input_tracker.process_button("down")
		
		if responses.is_empty():
			if player_up == other_germs_up:
				$Sounds/PlayerDown.play()
			else:
				root.input_tracker.perfect_loss.emit()
				$Sounds/VoiceFree.play()

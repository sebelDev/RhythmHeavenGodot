## Works similarly to Germ Aerobics.
class_name XciBackupSpotlight extends GameEngine

## -1 means left. 0 means middle. 1 means right
var _player_side: int = 0
var _player_posing := false

## Side the other dancers are on.
var _others_side: int = 0:
	set(value):
		_others_side = value
		$Label.text = str(value)

var next_step: int = -1
var stop_step: int = -1
var step_i: int = 0

var step_side: int = 0
var side_changed: bool = false

var _voice_volume: float = 1.0

## -1 means none. 0 means posing. 1 means dancing.
var rhythm = -1

## Starts posing. [param tick] must be the current tick for this to work properly.[br]
## The first rest is 2 beats after this is called[br]. The first input is 3 beats after this is called.
func c_start_posing(tick: int) -> void:
	
	# Step until reaching tick before changing step related values.
	if rhythm == 1:
		for i in (tick + 48 - next_step)/48:
			single_step()
	
	if _player_side == 0:
		_player_side = 1
	
	if _others_side == 0:
		_others_side = 1
	
	_voice_volume = 1.0
	
	root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 24), $Sounds/Zu.play)
	root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 48), $Sounds/Kin00.play)
	
	root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 96), $Sounds/Guu00.play)
	rhythm = 0
	
	step_i = 0
	next_step = tick + 96


## Dance (including pose and turn). [param tick] must be the current tick for this to work properly.
func c_start_dance(tick: int) -> void:
	
	# Step until reaching tick before changing step related values.
	if rhythm == 0:
		for i in (tick + 48 - next_step)/48:
			single_step()
	
	#step_side *= -1
	_voice_volume = 1.0
	
	$Sounds/Dan00.play()
	play_directional_sign()
	
	root.metronome.schedule_callable(tick+48, $Sounds/Dan01.play)
	root.metronome.schedule_callable(tick+48, play_directional_sign)
	
	rhythm = 1
	step_i = 1
	next_step = tick + 48


## Note: The countout starts one beat after this is called.
func c_countout(tick: int) -> void:
	
	root.metronome.schedule_callable(tick+24, func():
		_voice_volume = 0.0
	)
	root.metronome.schedule_callable(tick+48, $Sounds/VoiceStopThree.play)
	root.metronome.schedule_callable(tick+96, $Sounds/VoiceStopTwo.play)
	root.metronome.schedule_callable(tick+144, $Sounds/VoiceStopOne.play)
	root.metronome.schedule_callable(tick+192, $Sounds/VoiceStopBrake.play)
	stop_step = tick + 192


## The first sound is 24 (unswung) ticks after this is called.
func c_flashy_move(tick: int) -> void:
	
	_voice_volume = 0.0
	
	root.metronome.schedule_callable(tick+24, $Sounds/Boom01.play)
	root.metronome.schedule_callable(tick+24, play_directional_sign)
	
	root.metronome.schedule_callable(tick+48, $Sounds/Boom00.play)
	root.metronome.schedule_callable(tick+48, play_directional_sign)
	
	# Change voice volume just before posing
	root.metronome.schedule_callable(tick+96+24, func():
		_voice_volume = 1.0
	)
	
	step_side *= -1
	side_changed = true
	
	create_turn_input(tick+96+24, step_side)
	create_pose_input(tick+144)
	
	if rhythm == 0:
		step_i = 0
		next_step = tick + 192
	if rhythm == 1:
		step_i = 1
		next_step = tick + 144


func unnecessary_turn() -> void:
	
	if _others_side != _player_side:
		root.input_tracker.perfect_loss.emit()
		print("Unnecessary turn.")
		
		$Sounds/Damage.play()
		$Sounds/PlayerUp.play()
	else:
		print("Yeah that's what I thought.")
		$Sounds/PlayerDown.play()


func play_hai_voice(volume_linear: float) -> void:
	
	$Sounds/Hai00.volume_linear = volume_linear
	$Sounds/Hai00.play()


func play_directional_sign() -> void:
	
	if step_side == 1:
		$Sounds/SignRight.play()
	elif step_side == -1:
		$Sounds/SignLeft.play()


func on_pose_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		$Sounds/Clap.play()
	else:
		root.input_tracker.perfect_loss.emit()
		$Sounds/Slip.play()
		print("Nope")


func on_turn_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		$Sounds/StepA.play()
	else:
		root.input_tracker.perfect_loss.emit()
		$Sounds/Slip.play()
		print("Nope")


func on_miss(cue: InputTracker.Cue) -> void:
	
	root.input_tracker.perfect_loss.emit()
	$Sounds/Damage.play()
	print("Missed.")


func on_turn_miss(cue: InputTracker.Cue) -> void:
	
	if _player_side != _others_side:
		on_miss(cue)


func create_pose_input(tick: int) -> void:
	
	root.input_tracker.remove_cues_at(tick, self)
	
	var cue = InputTracker.Cue.new(tick, on_pose_input, on_miss, self)
	cue.label = "Pose"
	root.input_tracker.cues.append(cue)


func create_turn_input(tick: int, side: int) -> void:
	
	root.input_tracker.remove_cues_at(tick, self)
	
	var action = ""
	if side == -1:
		action = "left"
	elif side == 1:
		action = "right"
	
	var cue = InputTracker.Cue.new(tick, on_turn_input, on_turn_miss, self, InputTracker.Cue.InputType.PRESS, [action])
	cue.label = "Turn" + action
	root.input_tracker.cues.append(cue)
	
	root.metronome.schedule_callable(tick, func():
		_others_side = side
	)


func single_step() -> void:
	
	next_step += 48
	
	if _voice_volume > 0.0:
		_voice_volume -= 0.125
	
	if rhythm == 0 and step_side == 0:
		step_side = 1
	
	# Second beat.
	if step_i % 2 == 0:
		
		if rhythm == 0:
			_player_posing = false
			
		root.metronome.schedule_callable(next_step, play_hai_voice, [_voice_volume])
		side_changed = false
		create_pose_input(next_step)
	elif rhythm == 1:
		create_turn_input(next_step, step_side)
	
	if !side_changed:
		step_side = -_others_side
		side_changed = true
	
	step_i += 1
	
	if stop_step == next_step:
		rhythm = -1
		step_i = 0
		next_step = -1
		if rhythm == 1: step_side *= -1


func engine_process() -> void:
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		single_step()


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("left") and _player_side != -1:
		
		_player_side = -1
		_player_posing = false
		var responses = root.input_tracker.process_button("left", self)
		
		if responses.is_empty():
			unnecessary_turn()
	
	if controller.is_action_just_pressed("right") and _player_side != 1:
		
		_player_side = 1
		_player_posing = false
		var responses = root.input_tracker.process_button("right", self)
		
		if responses.is_empty():
			unnecessary_turn()
	
	if controller.is_action_just_pressed("a") and not _player_posing:
		
		_player_posing = true
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			
			root.input_tracker.perfect_loss.emit()
			print("Unnecessary pose.")
			$Sounds/Damage.play()

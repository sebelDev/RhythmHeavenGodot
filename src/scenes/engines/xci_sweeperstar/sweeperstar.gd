class_name XciSweeperStar extends GameEngine

# Bugs: voice volume issues

@export var sweep_voice_offset: int = -6

var _next_hit: int = -1
var _spinning := false
var _spin_is_valid := false

var _last_step: int = -1
var _next_step: int = -1
var _step_count: int = 0
var _stop_step: int = -1

var _voice_volume: float = 1.0

var _others_spinning := false

## And go!
func c_start_sweeping(current_tick: int) -> void:
	$Sounds/SignStart00.play()
	root.metronome.schedule_callable(current_tick + 48, $Sounds/SignStart01.play)
	_next_step = current_tick + 96
	_stop_step = -1
	_step_count = 0


## 3, 2, 1!
func c_stop_sweeping(current_tick: int) -> void:
	$Sounds/SignBreak00.play()
	root.metronome.schedule_callable(current_tick+48, $Sounds/SignBreak01.play)
	root.metronome.schedule_callable(current_tick+96, $Sounds/SignBreak02.play)
	_stop_step = current_tick + 144


## Spin spin! The first cue sound is 2 beats after this is called
func c_spin(current_tick: int) -> void:
	
	# KTB stuff
	if _next_step > 0 and not _stop_step > 0:
		
		_voice_volume = 0.0
		step_until(current_tick+96)
		
		_next_step = current_tick + 240
		
		root.metronome.schedule_callable(current_tick + 239, func():
			_voice_volume = 1.0
		)
	
	root.metronome.schedule_callable(current_tick+80, $Sounds/SignTurn00.play)
	root.metronome.schedule_callable(current_tick+132, $Sounds/SignTurn01.play)
	
	var twirl = InputTracker.Cue.new(current_tick + 192, on_spin, on_spin_miss, self, InputTracker.Cue.InputType.PRESS, ["left"])
	twirl.label = "Twirl"
	root.input_tracker.cues.append(twirl)
	var pose = InputTracker.Cue.new(current_tick + 240, on_pose, on_pose_miss, self, InputTracker.Cue.InputType.PRESS, ["b"])
	pose.label = "Pose"
	root.input_tracker.cues.append(pose)
	
	root.metronome.schedule_callable(current_tick + 192, func():
		_others_spinning = true
	)
	root.metronome.schedule_callable(current_tick + 240, func():
		_others_spinning = false
	)


## Gogo! First cue sound is 24 swung ticks after the command
func c_triple_sweep(tick: int) -> void:
	
	_voice_volume = 0.0
	
	if _next_step > 0 and not _stop_step > 0:
		#step_until(root.metronome.get_tick_swung(tick + 240))
		_next_step = root.metronome.get_tick_swung(tick + 192)
		
	root.metronome.schedule_callable(tick + 72, func():
		_voice_volume = 1.0
	)
	
	root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 24), $Sounds/Sign3Time00.play)
	root.metronome.schedule_callable(root.metronome.get_tick_swung(tick + 48), $Sounds/Sign3Time01.play)
	
	create_sweep_input(root.metronome.get_tick_swung(tick + 96))
	create_sweep_input(root.metronome.get_tick_swung(tick + 144))
	create_sweep_input(root.metronome.get_tick_swung(tick + 192))


func create_sweep_input(tick: int) -> void:
	
	root.metronome.schedule_callable(tick + sweep_voice_offset, $Sounds/VoiceBrush01.play)
	
	var cue = InputTracker.Cue.new(tick, on_sweep, on_sweep_miss, self)
	cue.label = "Sweep"
	root.input_tracker.cues.append(cue)


func on_sweep(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		$Sounds/BrushCool02.play()
	else:
		print("Bad")
		$Sounds/HitHard02.play()
		root.input_tracker.perfect_loss.emit()


func on_sweep_miss(cue) -> void:
	
	_spinning = false
	root.input_tracker.perfect_loss.emit()
	$Sounds/HitHard00.play()


func on_spin(cue: InputTracker.Cue, result: int) -> void:
	
	$Sounds/HitSoft.stop()
	
	_spin_is_valid = true
	if abs(result) < 3:
		_next_hit = -1
		$Sounds/TurnCool.play()
	else:
		root.input_tracker.perfect_loss.emit()
		$Sounds/TurnNotCool.play()


func on_spin_miss(cue) -> void:
	
	_next_hit = 1
	$Sounds/HitSoft.play()
	root.input_tracker.perfect_loss.emit()


func on_pose(cue: InputTracker.Cue, result: int) -> void:
	
	_next_hit = -1
	if abs(result) < 3:
		$Sounds/FinishCool.play()
	else:
		root.input_tracker.perfect_loss.emit()
		$Sounds/FinishNotCool.play()


func on_pose_miss(cue) -> void:
	root.input_tracker.perfect_loss.emit()
	_next_hit = 1


func single_step() -> void:
	
	if _next_step > _stop_step and _stop_step > 0:
		_next_step = -1
		_stop_step = -1
		_step_count = 0
		return
	
	_last_step = _next_step
	_next_step += 48
	_step_count += 1
	
	if _step_count % 2 == 1:
		root.metronome.schedule_callable(_next_step-48, $Sounds/VoiceBrush00.play)
		create_sweep_input(_next_step)
	
	_voice_volume -= 0.125


## Calls [member _next_step] is equal to [param tick].
func step_until(tick: int) -> void:
	
	var steps_left = floori(float(tick - _next_step + 48) / 48.0)
	print(steps_left)
	
	for i in steps_left:
		single_step()


func engine_process() -> void:
	
	$Sounds/VoiceBrush00.volume_linear = _voice_volume
	$Sounds/VoiceBrush01.volume_linear = _voice_volume
	
	if not (_next_step > 0 and root.metronome.tick >= _next_step):
		return
	
	single_step()


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("left"):
		
		_spinning = true
		
		var responses = root.input_tracker.process_button("left", self)
		
		if responses.is_empty():
			print("Unnecessary twirl.")
			root.input_tracker.perfect_loss.emit()
			$Sounds/TurnNotCool.play()
			_next_hit = 1
		
	elif not controller.is_action_pressed("left"):
		_spinning = false
		_next_hit = -1
	
	if _spinning != _others_spinning:
		if root.metronome.tick >= _next_hit and _next_hit > 0:
			_next_hit = root.metronome.tick + 12
			$Sounds/HitSoft.play()
	
	if controller.is_action_just_pressed("a"):
		
		if _spinning:
			_spinning = false
			var responses = root.input_tracker.process_button("b", self)
			
			if responses.is_empty():
				print("Unnecessary pose.")
				root.input_tracker.perfect_loss.emit()
				$Sounds/FinishNotCool.play()
		else:
			var responses = root.input_tracker.process_button("a", self)
			
			if responses.is_empty():
				print("Unnecessary sweep.")
				root.input_tracker.perfect_loss.emit()
				$Sounds/HitHard01.play()

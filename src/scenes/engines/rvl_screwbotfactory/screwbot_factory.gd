class_name RvlScrewbotFactory extends GameEngine

@onready var claw_arm: BXCADRenderer = $Visuals/Claw/Arm
@onready var crane: BXCADRenderer = $Visuals/Crane
@onready var robot_template: InstancePlaceholder = %RobotTemplate

## -1 means none. 0 means grey. 1 means white.
var _crane_robot: int = -1

var _last_a_press: int = -1
var _last_b_press: int = -1

var _last_a_release: int = -1
var _last_b_release: int = -1

var _a_release_expiry: int = -1
var _b_release_expiry: int = -1

var _cooldown: int = -1

var _robots_on_conveyor: Array[BXCADRenderer] = []

var screwing: bool = false
var current_release_input: InputTracker.Cue

var conveyor_moving := false

var _next_step: int = -1

func engine_handle_inputs() -> void:
	
	if root.metronome.tick < _cooldown:
		return
	
	if controller.is_action_just_pressed("a"):
		$Sounds/FreeA.play()
		claw_arm.play_animation(12, root.metronome.get_spb() * 4.0)
		claw_arm.position.y = -323.0
		
		_last_a_press = root.metronome.tick
	
	if controller.is_action_just_pressed("b"):
		$Sounds/FreeB.play()
		claw_arm.play_animation(13, root.metronome.get_spb() * 4.0)
		claw_arm.position.y = -323.0
		
		_last_b_press = root.metronome.tick
	
	if controller.is_action_just_released("a"):
		_last_a_release = root.metronome.tick
		if screwing:
			_a_release_expiry = root.metronome.tick + 4
		
	if controller.is_action_just_released("b"):
		_last_b_release = root.metronome.tick
		if screwing:
			_b_release_expiry = root.metronome.tick + 4
	
	
	if _last_a_press > 0 and _last_b_press > 0:
		var diff = abs(_last_a_press - _last_b_press)
		if diff <= 4:
			_last_a_press = -1
			_last_b_press = -1
			
			var responses = root.input_tracker.process_button("a", self)
			
			if responses.is_empty():
				$Sounds/FreeClaw.play()
				claw_arm.position.y = -287.0
				claw_arm.play_animation(11, root.metronome.get_spb() * 3.0)
			
			return
		else:
			_last_a_press = -1
			_last_b_press = -1
			_cooldown = root.metronome.tick + 24
		
		return
	
	if screwing:
		
		if _a_release_expiry > 0 or _b_release_expiry > 0:
			var failed = (root.metronome.tick > _a_release_expiry and _a_release_expiry > 0) or (root.metronome.tick > _b_release_expiry and _b_release_expiry > 0)
			if failed:
				print(root.metronome.tick, " ", _a_release_expiry, " ", _b_release_expiry)
				on_release_fail(current_release_input)
				return
		
		var released_a = abs(root.metronome.tick - _last_a_release) <= 4
		var released_b = abs(root.metronome.tick - _last_b_release) <= 4
		
		if released_a and released_b:
			_last_a_release = -1
			_last_b_release = -1
			_a_release_expiry = -1
			_b_release_expiry = -1
			var responses = root.input_tracker.process_button("a", self, InputTracker.Cue.InputType.RELEASE)
			
			if responses.is_empty():
				print("WAY too early")
				
				if current_release_input != null:
					root.input_tracker.cues.erase(current_release_input)
				
				end_screw()
				root.input_tracker.perfect_loss.emit()


func engine_process() -> void:
	
	if root.metronome.tick >= _next_step:
		_next_step += 48
		for r in _robots_on_conveyor:
			if abs(r.get_meta("result")) < 3:
				if r.frame > 3.0:
					if r.index == 40:
						r.play_animation(56, root.metronome.get_spb())
					elif r.index == 39:
						r.play_animation(55, root.metronome.get_spb())
					else:
						r.play_animation(r.index, root.metronome.get_spb())
	
	if conveyor_moving:
		$Visuals/Belt.frame = fmod(root.metronome.tick, 8)
		
		for r in _robots_on_conveyor:
			r.position.x -= 5.0 * (root.metronome.get_bpm() / 105.0)
			if r.position.x <= -568.0:
				_robots_on_conveyor.erase(r)
				r.queue_free()


func play_sound_if_screwing(sound: AudioStreamPlayer) -> void:
	
	if screwing:
		sound.play()


func on_hold_input(cue: InputTracker.Cue, result: int) -> void:
	
	current_release_input = cue.metadata.get("release")
	conveyor_moving = false
	
	if cue.metadata.get("robot") == 0:
		claw_arm.play_animation(5, root.metronome.get_spb())
		claw_arm.position.y = -323.0
	else:
		claw_arm.play_animation(6, root.metronome.get_spb())
		claw_arm.position.y = -323.0
	
	if abs(result) > 2:
		root.input_tracker.perfect_loss.emit()
		$Sounds/Slip.play()
	else:
		root.input_tracker.accurate_input.emit(result, cue.tick)
	
	screwing = true
	$Sounds/Claw.play()
	$Sounds/WhirLoop.play()
	
	for i in 22:
		var tick = cue.tick + (i * 4) + 2
		root.metronome.schedule_callable(tick, play_sound_if_screwing, [get_node("Sounds/Tick" + str(i + 1))])


func on_hold_miss(cue: InputTracker.Cue) -> void:
	
	root.input_tracker.perfect_loss.emit()
	var meta = cue.metadata as Dictionary
	
	# Erase the release input
	root.input_tracker.cues.erase(meta.get("release"))


func on_release_input(cue: InputTracker.Cue, result: int) -> void:
	
	claw_arm.play_animation(16, root.metronome.get_spb())
	claw_arm.position.y = -323.0
	
	end_screw()
	
	var new_robot = robot_template.create_instance() as BXCADRenderer
	new_robot.visible = true
	new_robot.set_meta("result", result)
	_robots_on_conveyor.append(new_robot)
	
	if abs(result) < 3:
		
		root.input_tracker.accurate_input.emit(result, cue.tick)
		$Sounds/WhirRelease.play()
		$Sounds/Complete.play()
		
		if cue.metadata.get("robot") == 0:
			new_robot.play_animation(40, root.metronome.get_spb())
			root.metronome.schedule_callable(cue.tick + 24, $Sounds/Oh.play)
			root.metronome.schedule_callable(cue.tick + 44, $Sounds/Yeah.play)
		else:
			new_robot.play_animation(39, root.metronome.get_spb())
			root.metronome.schedule_callable(cue.tick + 24, $Sounds/Let.play)
			root.metronome.schedule_callable(cue.tick + 36, $Sounds/Ts.play)
			root.metronome.schedule_callable(cue.tick + 48, $Sounds/Go.play)
		
	else:
		root.input_tracker.perfect_loss.emit()
		# Late
		if result > 0:
			$Sounds/Eek.play()
			$Sounds/Scream.play()
			if cue.metadata.get("robot") == 0:
				new_robot.play_animation(44, root.metronome.get_spb())
			else:
				new_robot.play_animation(43, root.metronome.get_spb())
		else:
			$Sounds/Boing.play()
			
			if cue.metadata.get("robot") == 0:
				new_robot.play_animation(42, root.metronome.get_spb())
			else:
				new_robot.play_animation(41, root.metronome.get_spb())


func on_release_miss(cue: InputTracker.Cue) -> void:
	
	root.input_tracker.perfect_loss.emit()
	$Sounds/Scream.play()
	$Sounds/Overscrew.play()


func on_release_fail(cue: InputTracker.Cue) -> void:
	
	print('Fail')
	
	cue.failed = true
	cue.satisfied = true
	
	$Sounds/Slap.play()
	_last_a_release = -1
	_last_b_release = -1
	_a_release_expiry = -1
	_b_release_expiry = -1
	
	root.input_tracker.perfect_loss.emit()
	root.input_tracker.cues.erase(current_release_input)
	end_screw()


func end_screw() -> void:
	
	$Sounds/WhirLoop.stop()
	screwing = false
	current_release_input = null


## Crane goes offscreen. Purely for visuals and doesn't affect gameplay.
func c_crane_lower() -> void:
	crane.play_animation(60, root.metronome.get_spb())


func c_crane_grab_grey(current_tick: int) -> void:
	
	_crane_robot = 0
	crane.play_animation(62, root.metronome.get_spb() * 2.5)
	
	$Sounds/BlackCrane1.play()
	root.metronome.schedule_callable(current_tick + 24, $Sounds/BlackCrane2.play)


func c_crane_grab_white(current_tick: int) -> void:
	
	_crane_robot = 1
	crane.play_animation(61, root.metronome.get_spb() * 2.5)
	
	$Sounds/WhiteCrane.play()
	$Sounds/BlackCrane1.play()
	root.metronome.schedule_callable(current_tick + 24, $Sounds/WhiteCrane.play)
	root.metronome.schedule_callable(current_tick + 24, $Sounds/BlackCrane2.play)


func c_crane_place(current_tick: int) -> void:
	
	if not (claw_arm.playing_animation and claw_arm.index != 16):
		claw_arm.play_animation(4, root.metronome.get_spb() * 3.0)
		claw_arm.position.y = -323.0
	
	conveyor_moving = true
	var release_tick = current_tick
	
	if _crane_robot == 0:
		release_tick += 144
		$Sounds/OhyeahPlace.play()
		crane.play_animation(58, root.metronome.get_spb() * 0.5)
	elif _crane_robot == 1:
		release_tick += 96
		$Sounds/LetsgoPlace.play()
		crane.play_animation(57, root.metronome.get_spb() * 0.5)
	
	var hold = InputTracker.Cue.new(current_tick+48, on_hold_input, on_hold_miss, self)
	var release = InputTracker.Cue.new(release_tick, on_release_input, on_release_miss, self, InputTracker.Cue.InputType.RELEASE)
	
	hold.label = "ScrewStart"
	release.label = "ScrewEnd"
	
	hold.metadata = {"release": release, "robot": _crane_robot}
	release.metadata = {"robot": _crane_robot}
	
	_crane_robot = -1
	
	root.input_tracker.cues.append(hold)
	root.input_tracker.cues.append(release)

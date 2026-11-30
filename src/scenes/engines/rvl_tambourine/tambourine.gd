class_name RvlTambourine extends GameEngine

@onready var player_hands: BXCADRenderer = $Visuals/PlayerHands
@onready var monkey_body: BXCADRenderer = $Visuals/MonkeyBody
@onready var monkey_head: BXCADRenderer = $Visuals/HeadPivot/MonkeyHead

@onready var frog: BXCADRenderer = $Visuals/HeadPivot/Frog

var _suspense_cue: InputTracker.Cue

var _last_a_press: int = -1
var _last_b_press: int = -1

var _unnecessary_shake: bool = false

var failed := false

var monkey_is_playing := false

func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		root.input_tracker.accurate_input.emit(result, cue.tick)
	else:
		on_miss()
		print("Barely")


func on_miss(cue: InputTracker.Cue = null) -> void:
	
	root.input_tracker.perfect_loss.emit()
	$Sounds/PlayerDone.stop()
	
	if not failed:
		
		frog.visible = true
		frog.play_animation(0, root.metronome.get_spb() * 0.5)
		root.metronome.schedule_callable(root.metronome.tick + 24, frog.play_animation, [1, root.metronome.get_spb() * 0.5])
		
		$Sounds/Frog.play()
		failed = true
		
		if not monkey_is_playing:
			monkey_head.play_animation(8, root.metronome.get_spb())


func reset_frog() -> void:
	
	if not frog.visible:
		return
	
	frog.play_animation(0, root.metronome.get_spb())
	root.metronome.schedule_callable(root.metronome.tick + 48, func():
		frog.visible = false
	)


func create_input(tick: int, action: String) -> void:
	
	var cue = InputTracker.Cue.new(tick, on_input, on_miss, self, InputTracker.Cue.InputType.PRESS, [action])
	cue.label = "Tambourine" + action.to_upper()
	
	root.input_tracker.cues.append(cue)
	root.metronome.schedule_callable(tick, func():
		monkey_body.play_animation(0, root.metronome.get_spb())
	)


func monkey_action(action: String, long: bool = false) -> void:
	
	if action == "a":
		monkey_head.play_animation(11, 1.0)
		monkey_body.play_animation(3, root.metronome.get_spb())
		$Sounds/MonkeyShake.play()
	elif action == "b":
		monkey_head.play_animation(11, 1.0)
		if long:
			monkey_body.play_animation(5, root.metronome.get_spb())
		else:
			monkey_body.play_animation(4, root.metronome.get_spb())
		$Sounds/MonkeyHit.play()


func monkey_done() -> void:
	
	print("Your turn!")
	monkey_is_playing = false
	failed = false
	reset_frog()
	$Sounds/MonkeyDone.play()
	
	monkey_body.play_animation(1, root.metronome.get_spb())
	monkey_head.play_animation(9, root.metronome.get_spb())


func player_done() -> void:
	
	if not failed:
		print("Nice!")
		$Sounds/PlayerDone.play()
		monkey_head.play_animation(7, root.metronome.get_spb())
	else:
		failed = false
		reset_frog()


## Monkey performs a pattern and inputs are created and returns the tick the player is finished.[br]
## [param pattern] should be a string consisting of the characters [code]a[/code], [code]b[/code], or [code] [/code].[br]
## [param interval] should be a number in ticks, specifying the amount of time between each step of the pattern.
func c_pattern(current_tick: int, pattern: String, interval: int) -> int:
	
	monkey_is_playing = true
	failed = false
	reset_frog()
	
	var x = 0
	for i in pattern:
		x += 1
		if i == " ":
			current_tick += interval
			continue
		
		root.metronome.schedule_callable(current_tick, monkey_action, [i, x == len(pattern)])
		current_tick += interval
	
	root.metronome.schedule_callable(current_tick, monkey_done)
	current_tick += 48
	
	for i in pattern:
		if i == " ":
			current_tick += interval
			continue
		
		create_input(current_tick, i)
		current_tick += interval
	
	root.metronome.schedule_callable(current_tick, player_done)
	
	return current_tick


func engine_handle_inputs() -> void:
	
	# Player pressed A.
	if controller.is_action_just_pressed("a"):
		
		_last_a_press = root.metronome.tick
		$Sounds/PlayerShake.play()
		player_hands.play_animation(14, root.metronome.get_spb())
		
		var responses = root.input_tracker.process_button("a", self)
		
		# In 4 ticks if the A press was not needed and B is not pressed,
		# it will be considered an unnecessary shake.
		if responses.is_empty():
			_unnecessary_shake = true
		else:
			_suspense_cue = responses[0]
	
	if controller.is_action_just_pressed("b"):
		_last_b_press = root.metronome.tick
	
	
	if _last_a_press > 0:
		
		if _last_b_press > 0:
			
			if abs(_last_a_press - _last_b_press) <= 4:
				_unnecessary_shake = false
				_last_a_press = -1
				_last_b_press = -1
				
				$Sounds/PlayerShake.stop()
				$Sounds/PlayerHit.play()
				player_hands.play_animation(15, root.metronome.get_spb())
				
				# The player pressed A+B, not A, so a satisfied A cue should be undone
				if _suspense_cue != null:
					root.input_tracker.undo_cue_satisfy(_suspense_cue)
					_suspense_cue = null
				
				var responses = root.input_tracker.process_button("b")
				if responses.is_empty():
					
					on_miss()
					root.input_tracker.perfect_loss.emit()
					
					print("Unnecessary hit.")
				
				return
		
		# The shake from 4 ticks ago has not been turned into a hit
		if root.metronome.tick > _last_a_press + 4 and _unnecessary_shake:
			_last_a_press = -1
			_unnecessary_shake = false
			
			on_miss()
			
			print("Unnecessary shake.")

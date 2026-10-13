## Game engine for glee club.
class_name NtrGleeClub extends GameEngine

## Whether the player's yap is closed or not.
var yap_closed := false

@onready var player_voice: AudioStreamPlayer = $Sounds/Voice2
@onready var player_wail: AudioStreamPlayer = $Sounds/Wail2
@onready var player_wail_start: AudioStreamPlayer = $Sounds/WailStart2


func _ready() -> void:
	
	yap_closed = controller.is_touchscreen_down()
	if not yap_closed:
		player_voice.play()


func choir_kid_open(i: int) -> void:
	
	$Sounds.get_node("Voice" + str(i)).play()


func choir_kid_close(i: int) -> void:
	
	$Sounds.get_node("Voice" + str(i)).stop()
	$Sounds/Close.play()


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		print('Good.')
	else:
		print("Barely..")
		root.input_tracker.perfect_loss.emit()


func on_miss(cue) -> void:
	
	print(">:(")
	root.input_tracker.perfect_loss.emit()


## Makes the first 2 choir kids sing and sets up an input!
func c_open(current_tick: int, interval: int, pitch: PackedInt32Array) -> int:
	
	choir_kid_open(0)
	
	current_tick += interval
	root.metronome.schedule_callable(current_tick, choir_kid_open, [1])
	
	current_tick += interval
	var cue = InputTracker.Cue.new(current_tick, on_input, on_miss, self, InputTracker.Cue.InputType.RELEASE)
	cue.label = "Open"
	root.input_tracker.cues.append(cue)
	
	return current_tick


## Makes the first 2 choir kids close and sets up an input!
func c_close(current_tick: int, interval: int, pitch: PackedInt32Array) -> int:
	
	choir_kid_close(0)
	
	current_tick += interval
	root.metronome.schedule_callable(current_tick, choir_kid_close, [1])
	
	current_tick += interval
	var cue = InputTracker.Cue.new(current_tick, on_input, on_miss, self, InputTracker.Cue.InputType.PRESS)
	cue.label = "Close"
	root.input_tracker.cues.append(cue)
	
	return current_tick


## All choir kids stop singing 1 beat after [param current_tick].[br]
## Faithful to DS, this does not have a cue
func c_allclose(current_tick: int) -> void:
	
	var close_tick = current_tick + 48
	root.metronome.schedule_callable(close_tick, choir_kid_close, [0])
	root.metronome.schedule_callable(close_tick, choir_kid_close, [1])
	
	var cue = InputTracker.Cue.new(close_tick, on_input, on_miss, self, InputTracker.Cue.InputType.PRESS)
	cue.label = "Allclose"
	root.input_tracker.cues.append(cue)


## Together now![br]
## [param full] determines whether the full voice clip will be used or if it will be split into pieces. If [code]true[/code], the inputs will automatically be timed with a swing of [code]32[/code] ticks.[br]\
## [param close_input] determines whether the choir kids close their yaps after wailing. For remix purposes, this can be set to false.
func c_togethernow(current_tick: int, full := true, close_input := true) -> int:
	
	if full:
		
		# Pitch like in Remix 1 DS
		$Sounds/TogetherNowFull.pitch_scale = root.metronome.get_bpm() / 120
		root.metronome.schedule_callable(current_tick + root.metronome.swing, $Sounds/TogetherNowFull.play)
		
	else:
		
		# Have the cue be affected by swing or lack thereof.
		root.metronome.schedule_callable(current_tick + root.metronome.swing, $Sounds/TogetherNow0.play)
		root.metronome.schedule_callable(current_tick + 48, $Sounds/TogetherNow1.play)
		root.metronome.schedule_callable(current_tick + 48 + root.metronome.swing, $Sounds/TogetherNow2.play)
		root.metronome.schedule_callable(current_tick + 96, $Sounds/TogetherNow3.play)
	
	var swing = root.metronome.swing
	
	# Full voice cue always uses 32 swing
	if full:
		swing = 32
	
	var wail = InputTracker.Cue.new(current_tick + 96 + swing, on_input, on_miss, self, InputTracker.Cue.InputType.RELEASE, ["b"])
	wail.label = "WailOpen"
	root.input_tracker.cues.append(wail)
	
	if close_input:
		var close = InputTracker.Cue.new(current_tick + 144 + swing, on_input, on_miss, self)
		close.label = "WailClose"
		root.input_tracker.cues.append(close)
	
	return 0


func engine_handle_inputs() -> void:
	
	if controller.is_touchscreen_down() and not yap_closed:
		
		$Sounds/Close.play()
		player_voice.stop()
		yap_closed = true
		
		var responses = root.input_tracker.process_button("a", self)
		if responses.is_empty():
			root.input_tracker.perfect_loss.emit()
			print('Unnecessary mouth close.')
	
	elif yap_closed and not (controller.is_touchscreen_down()):
		
		player_voice.play()
		yap_closed = false
		
		# Wail!
		if controller.is_last_movement_a_flick():
			
			$Sounds/WailStart2.play()
			
			var responses = root.input_tracker.process_button("b", self, InputTracker.Cue.InputType.RELEASE)
			if responses.is_empty():
				root.input_tracker.perfect_loss.emit()
				print('Unnecessary wail.')
			
			return
		
		# Regular sing
		var responses = root.input_tracker.process_button("a", self, InputTracker.Cue.InputType.RELEASE)
		if responses.is_empty():
			root.input_tracker.perfect_loss.emit()
			print('Unnecessary mouth open.')

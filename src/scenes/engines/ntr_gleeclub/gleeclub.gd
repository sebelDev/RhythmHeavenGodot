## Game engine for glee club.[br]
## In this script, "note" always refers to semitones.
class_name NtrGleeClub extends GameEngine

## Which semitone are the sing sounds natively at?
## A Heaven Studio dev said the default pitch is at G#
const SEMITONE_OFFSET = 8

## Whether the player's yap is closed or not.
var yap_closed := false

@onready var player_voice: AudioStreamPlayer = $Sounds/Voice2
@onready var player_wail: AudioStreamPlayer = $Sounds/Wail2
@onready var player_wail_start: AudioStreamPlayer = $Sounds/WailStart2

## The absolute semitone the player will sing the next time their yap is opened
var next_player_note = SEMITONE_OFFSET

## If true, all press and release inputs will be responded to.[br]
## Different to setting [member controller.enabled] as the controller object will act as if the player released the touchscreen, which may not be desired in some cases.[br]
## E.g. during a fadeout when the player might release before the engine is actually unloaded
var listening_for_inputs := true

func _ready() -> void:
	
	yap_closed = controller.is_touchscreen_down()
	if not yap_closed:
		choir_kid_open(2, next_player_note)


## Accounts for [member SEMITONE_OFFSET]
static func semitone_to_pitch(semitone: int) -> float:
	
	semitone -= SEMITONE_OFFSET
	
	var playback_rate = pow(2.0, (semitone / 12.0))
	
	return playback_rate


func choir_kid_open(i: int, semitone: int, wail := false) -> void:
	
	var playback_rate = semitone_to_pitch(semitone)
	
	var sound
	if wail:
		semitone -= 1
		sound = $Sounds.get_node("Wail" + str(i))
	else:
		sound = $Sounds.get_node("Voice" + str(i))
	
	sound.pitch_scale = playback_rate
	sound.play()


func choir_kid_close(i: int) -> void:
	
	$Sounds.get_node("Voice" + str(i)).stop()
	$Sounds.get_node("Wail" + str(i)).stop()
	$Sounds/Close.play()


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		root.input_tracker.accurate_input.emit(result, cue.tick)
	else:
		print("Barely..")
		root.input_tracker.perfect_loss.emit()


func on_miss(cue) -> void:
	
	#print(">:(")
	root.input_tracker.perfect_loss.emit()


## Makes the first 2 choir kids sing and sets up an input!
func c_open(current_tick: int, interval: int, notes: PackedInt32Array = [6, 6, 6]) -> int:
	
	if notes.get(2) != null:
		next_player_note = notes.get(2)
	
	choir_kid_open(0, notes[0])
	
	current_tick += interval
	root.metronome.schedule_callable(current_tick, choir_kid_open, [1, notes[1]])
	
	current_tick += interval
	var cue = InputTracker.Cue.new(current_tick, on_input, on_miss, self, InputTracker.Cue.InputType.RELEASE)
	cue.label = "Open"
	root.input_tracker.cues.append(cue)
	
	return current_tick


## Makes the first 2 choir kids close and sets up an input!
func c_close(current_tick: int, interval: int) -> int:
	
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
func c_allclose(current_tick: int, baton := false) -> void:
	
	if baton:
		print("HEY!")
		$Sounds/BatonUp.play()
	
	var close_tick = current_tick + 48
	root.metronome.schedule_callable(close_tick, choir_kid_close, [0])
	root.metronome.schedule_callable(close_tick, choir_kid_close, [1])
	
	if baton:
		root.metronome.schedule_callable(close_tick, $Sounds/BatonDown.play)
	
	var cue = InputTracker.Cue.new(close_tick, on_input, on_miss, self, InputTracker.Cue.InputType.PRESS)
	cue.label = "Allclose"
	root.input_tracker.cues.append(cue)


## Together now![br]
## [param full] determines whether the full voice clip will be used or if it will be split into pieces. If [code]true[/code], the inputs will automatically be timed with a swing of [code]32[/code] ticks.[br]\
## [param close_input] determines whether the choir kids close their yaps after wailing. For remix purposes, this can be set to false.
func c_togethernow(current_tick: int, chord: PackedInt32Array = [6, 6, 6], full := true, close_input := true) -> int:
	
	print("Together now!")
	
	if full:
		
		# Pitch like in Remix 1 DS
		$Sounds/TogetherNowFull.pitch_scale = root.metronome.get_bpm() / 124.0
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
	
	var open_tick = current_tick + 96 + swing
	var close_tick = open_tick + 48
	
	root.metronome.schedule_callable(open_tick, $Sounds/WailStart0.play)
	root.metronome.schedule_callable(open_tick, choir_kid_open, [0, chord[0], true])
	
	#root.metronome.schedule_callable(open_tick, $Sounds/WailStart1.play)
	root.metronome.schedule_callable(open_tick, choir_kid_open, [1, chord[1], true])
	
	next_player_note = chord[2]
	var wail = InputTracker.Cue.new(open_tick, on_input, on_miss, self, InputTracker.Cue.InputType.RELEASE, ["b"])
	wail.label = "WailOpen"
	root.input_tracker.cues.append(wail)
	
	if close_input:
		
		root.metronome.schedule_callable(close_tick, choir_kid_close, [0])
		root.metronome.schedule_callable(close_tick, choir_kid_close, [1])
		
		var close = InputTracker.Cue.new(close_tick, on_input, on_miss, self)
		close.label = "WailClose"
		root.input_tracker.cues.append(close)
	
	return 0


func engine_handle_inputs() -> void:
	
	if not listening_for_inputs:
		return
	
	if controller.is_touchscreen_down() and not yap_closed:
		
		choir_kid_close(2)
		yap_closed = true
		
		var responses = root.input_tracker.process_button("a", self)
		if responses.is_empty():
			root.input_tracker.perfect_loss.emit()
			print('Unnecessary mouth close.')
	
	elif yap_closed and not (controller.is_touchscreen_down()):
		
		var wailing = controller.is_last_movement_a_flick()
		choir_kid_open(2, next_player_note, wailing)
		yap_closed = false
		
		# Wail!
		if wailing:
			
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

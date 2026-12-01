## Lightning Bolting 1 and 2
class_name XciLightningBolting extends GameEngine

## Warp cooldown tick.
var next_warp := 0

func lightning_response(cue: InputTracker.Cue, result: int) -> void:
	
	if abs(result) < 3:
		print("Dodged!")
		$Sounds/Warp01.play()
		root.input_tracker.accurate_input.emit(result, cue.tick)
	else:
		print("Ouch..")
		$Sounds/Warp02.play()
		root.input_tracker.perfect_loss.emit()


func lightning_miss(cue: InputTracker.Cue) -> void:
	
	print("ZAP!!!!")
	root.input_tracker.perfect_loss.emit()
	$Sounds/Damage.play()
	
	# Missing activates warp cooldown
	next_warp = cue.tick + 24


## Starts a yellow lightning cloud 1 beat after [param tick].[br]
## by that i mean the first sound is one beat after, and the input is 3 beats after.[br]
## Automatically accounts for swing, even when on an offbeat.[br][br]
## If there is only one strike, the input should be 3 beats after the function.[br]
## If there are more than one, the last one will be 3 + ([param strikes] - 1)*2 beats after.
func c_yellow_cloud(tick: int, strikes: int = 1) -> void:
	
	var cue_tick = root.metronome.get_tick_swung(tick + 144)
	root.metronome.schedule_callable(
		root.metronome.get_tick_swung(tick + 48), 
		$Sounds/Yellow0.play
	)
	root.metronome.schedule_callable(
		root.metronome.get_tick_swung(tick + 48 + 24),
		$Sounds/Yellow1.play
	)
	root.metronome.schedule_callable(
		root.metronome.get_tick_swung(tick + 96), 
		$Sounds/Yellow0.play
	)
	root.metronome.schedule_callable(
		root.metronome.get_tick_swung(tick + 96 + 24),
		$Sounds/Yellow1.play
	)
	root.metronome.schedule_callable(
		cue_tick,
		$Sounds/Yellow2.play
	)
	
	var cue = InputTracker.Cue.new(cue_tick, lightning_response, lightning_miss, self)
	cue.label = "Yellow0"
	root.input_tracker.cues.append(cue)
	
	if strikes <= 1:
		return
	
	tick = cue_tick + 48
	for i in strikes - 1:
		
		root.metronome.schedule_callable(
			tick,
			$Sounds/Yellow1.play
		)
		
		root.metronome.schedule_callable(
			tick + 48,
			$Sounds/Yellow2.play
		)
		var strike = InputTracker.Cue.new(tick + 48, lightning_response, lightning_miss, self)
		strike.label = "Yellow" + str(i + 1)
		root.input_tracker.cues.append(strike)
		
		tick += 96


## Purple lightning strike. First cue sound is 24 ticks (swung) after [param tick].[br]
## The last input should be 0.5 + [param strikes] beats after this is called.
func c_purple_cloud(tick: int, strikes: int = 1) -> void:
	
	tick += 48
	root.metronome.schedule_callable(root.metronome.get_tick_swung(tick), $Sounds/Purple0.play)
	
	for i in strikes:
		tick += 24
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick), $Sounds/Purple0.play)
		tick += 24
		root.metronome.schedule_callable(root.metronome.get_tick_swung(tick), $Sounds/Purple0.play)
		tick += 24
		
		var cue = InputTracker.Cue.new(root.metronome.get_tick_swung(tick), lightning_response, lightning_miss, self)
		root.input_tracker.cues.append(cue)
		root.metronome.schedule_callable(
			root.metronome.get_tick_swung(tick), 
			$Sounds/Purple1.play
		)
		tick += 24


func engine_handle_inputs() -> void:
	
	if root.metronome.tick < next_warp:
		return
	
	if controller.is_action_just_pressed("a"):
		
		var responses = root.input_tracker.process_button("a", self)
		next_warp = root.metronome.tick + 12
		
		if responses.is_empty():
			print('Cute, but unnecessary.')
			$Sounds/Warp00.play()
			root.input_tracker.perfect_loss.emit()

class_name XciFlutterSpeed extends GameEngine

enum InsectType {DRAGONFLY, BUTTERFLY, HOPPER}

var next_swing: int = -1


func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	var meta = cue.metadata as Dictionary
	
	if abs(result) < 3:
		root.input_tracker.accurate_input.emit(result)
		$Sounds/Catch00.play()
		
		if meta.get("insect") == InsectType.DRAGONFLY:
			$Sounds/DragonflyCatched00.play()
		if meta.get("insect") == InsectType.BUTTERFLY:
			$Sounds/ButterflyCatched00.play()
		if meta.get("insect") == InsectType.HOPPER:
			$Sounds/HopperCatched00.play()
		
	else:
		
		root.input_tracker.perfect_loss.emit()
		if meta.get("insect") == InsectType.DRAGONFLY:
			$Sounds/DragonflyTouched00.play()
		if meta.get("insect") == InsectType.BUTTERFLY:
			$Sounds/ButterflyTouched00.play()
		if meta.get("insect") == InsectType.HOPPER:
			$Sounds/HopperTouched00.play()


func on_miss(cue) -> void:
	
	root.input_tracker.perfect_loss.emit()


func display_guide(num: int) -> void:
	
	$Sounds/Guide.play()
	print(num)


## Grasshopper. First cue sound is 2 intervals after the function, and the input is 5 intervals after.
func c_hopper(current_tick: int, interval: int = 24) -> void:
	
	root.metronome.schedule_callable(current_tick+interval*2, $Sounds/HopperSign00.play)
	root.metronome.schedule_callable(current_tick+interval*3, $Sounds/HopperSign00.play)
	root.metronome.schedule_callable(current_tick+interval*4, $Sounds/HopperSign01.play)
	
	var cue = InputTracker.Cue.new(current_tick+interval*5, on_input, on_miss, self)
	cue.label = "Hopper"
	cue.metadata = {"insect": InsectType.HOPPER}
	
	root.input_tracker.cues.append(cue)


## Butterfly. First cue sound is 2 intervals after the function, and the input is 4 intervals after.
func c_butterfly(current_tick: int, interval: int = 36, guide := false) -> void:
	
	root.metronome.schedule_callable(current_tick+interval*2, $Sounds/ButterflySign00.play)
	
	if guide:
		root.metronome.schedule_callable(current_tick+interval*2, display_guide, [1])
	
	root.metronome.schedule_callable(current_tick+interval*3, $Sounds/ButterflySign01.play)
	
	if guide:
		root.metronome.schedule_callable(current_tick+interval*3, display_guide, [2])
	
	var cue = InputTracker.Cue.new(current_tick+interval*4, on_input, on_miss, self)
	cue.label = "Butterfly"
	cue.metadata = {"insect": InsectType.BUTTERFLY}
	
	root.input_tracker.cues.append(cue)
	
	if guide:
		root.metronome.schedule_callable(current_tick+interval*4, display_guide, [3])


## Dragonfly. First cue sound is 2 intervals after the function, and the input is 4 intervals after.
func c_dragonfly(current_tick: int, interval: int = 48, guide := false) -> void:
	
	$Sounds/DragonflySign00.play()
	root.metronome.schedule_callable(current_tick+interval, $Sounds/DragonflySign01.play)
	
	if guide:
		root.metronome.schedule_callable(current_tick+interval, display_guide, [1])
		root.metronome.schedule_callable(current_tick+interval*2, display_guide, [2])
		root.metronome.schedule_callable(current_tick+interval*3, display_guide, [3])
		root.metronome.schedule_callable(current_tick+interval*4, display_guide, [4])
	
	var cue = InputTracker.Cue.new(current_tick+interval*4, on_input, on_miss, self)
	cue.label = "Dragonfly"
	cue.metadata = {"insect": InsectType.DRAGONFLY}
	
	root.input_tracker.cues.append(cue)


func engine_handle_inputs() -> void:
	
	if next_swing > root.metronome.tick:
		return
	
	if controller.is_action_just_pressed("a"):
		
		next_swing = root.metronome.tick + 24
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			
			print("Unnecessary swing.")
			root.input_tracker.perfect_loss.emit()
			$Sounds/Swing00.play()

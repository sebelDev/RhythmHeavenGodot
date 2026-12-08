class_name RvlDonkDonk extends GameEngine

var next_step: int = -1
var switch_step: int = -1
var stop_step: int = -1

## -1 means none. 0 means donk donk. 1 means deet deet dah. 10 means stopping.
var rhythm: int = -1

func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	if cue.metadata.get("rhythm") == 1:
		if is_practice:
			$Sounds/ClankPractice.play()
		else:
			$Sounds/Clank.play()
	else:
		if is_practice:
			$Sounds/ClonkPractice.play()
		else:
			$Sounds/Clonk.play()
	
	$Visuals/TheseGuys/Pivot/Body1.play_animation(4, root.metronome.get_spb() * 1.2)
	
	if abs(result) < 3:
		
		if cue.metadata.get("rhythm") == 10:
			$Sounds/Blastoff.play()
		
		root.input_tracker.accurate_input.emit(result, cue.tick)
		
		$Visuals/TheseGuys/Effect1B.play_animation(10, root.metronome.get_spb())
		$Visuals/TheseGuys/Effect2B.play_animation(10, root.metronome.get_spb())
		
		$Visuals/TheseGuys/Alien.play_animation(13, root.metronome.get_spb() * 0.5)
		
		#$Visuals/TheseGuys/Pole1.cancel_animation()
		
		$Visuals/TheseGuys/Body0.play_animation(4, root.metronome.get_spb() * 1.2)
		$Visuals/TheseGuys/Body2.play_animation(4, root.metronome.get_spb() * 1.2)
		
	else:
		print("Slip.")
		root.input_tracker.perfect_loss.emit()
		
		$Visuals/TheseGuys/Body0.play_animation(5, root.metronome.get_spb() * 1.2)
		$Visuals/TheseGuys/Pole1.play_animation(3, root.metronome.get_spb() * 2.0)
		$Visuals/TheseGuys/Body2.play_animation(5, root.metronome.get_spb() * 1.2)


func on_miss(cue: InputTracker.Cue) -> void:
	
	root.input_tracker.perfect_loss.emit()
	
	$Visuals/TheseGuys/Body0.play_animation(6, root.metronome.get_spb() * 1.5)
	$Visuals/TheseGuys/Body2.play_animation(6, root.metronome.get_spb() * 1.5)


func c_switch(current_tick: int) -> void:
	
	switch_step = current_tick + 96
	
	if rhythm == 0:
		root.metronome.schedule_callable(switch_step, $Sounds/DonkDwonk1.play)
		root.metronome.schedule_callable(switch_step + 32, $Sounds/DonkDwonk2.play)
	else:
		root.metronome.schedule_callable(switch_step, $Sounds/DeetDeetDoot1.play)
		root.metronome.schedule_callable(switch_step + 32, $Sounds/DeetDeetDoot2.play)
		root.metronome.schedule_callable(switch_step + 64, $Sounds/DeetDeetDoot3.play)
	
	if rhythm == -1:
		next_step = switch_step
		rhythm = 0


func play_donker_premotion(donker: BXCADRenderer) -> void:
	
	if donker.playing_animation and donker.index not in [4, 5]:
		donker.play_animation(7, root.metronome.get_spb())


func create_input(tick: int, input_rhythm: int, sound: AudioStreamPlayer = null) -> void:
	
	if sound != null:
		root.metronome.schedule_callable(tick, sound.play)
	
	root.metronome.schedule_callable(tick, play_donker_premotion, [$Visuals/TheseGuys/Body0])
	root.metronome.schedule_callable(tick, play_donker_premotion, [$Visuals/TheseGuys/Body2])
	
	var cue = InputTracker.Cue.new(tick, on_input, on_miss, self)
	cue.metadata = {"rhythm": input_rhythm}
	root.input_tracker.cues.append(cue)


func single_step() -> void:
	
	var stopping = next_step == stop_step
	
	next_step += 96
	
	var sound_0
	var sound_1
	var sound_2
	
	var switching = next_step == switch_step
	if not (switching or stopping):
		if rhythm == 0:
			sound_0 = $Sounds/DonkDonk1
			sound_1 = $Sounds/DonkDonk2
		elif rhythm == 1:
			sound_0 = $Sounds/DeetDeetDuh1
			sound_1 = $Sounds/DeetDeetDuh2
			sound_2 = $Sounds/DeetDeetDuh3
	
	if stopping:
		rhythm = 10
	
	create_input(next_step, rhythm, sound_0)
	
	if stopping:
		next_step = -1
		stop_step = -1
		switch_step = -1
		return
	
	create_input(next_step+32, rhythm, sound_1)
	
	if rhythm == 1:
		create_input(next_step+64, rhythm, sound_2)
	
	if switching:
		switch_step = -1
		if rhythm == 0:
			rhythm = 1
		else:
			rhythm = 0


func engine_process() -> void:
	
	# I KNEW IT I WAS RIGHT
	var part: CellSpritePart = $Visuals/TheseGuys/Pole1.get_chosen_part()
	if part != null:
		$Visuals/TheseGuys/Pivot.position = Vector2(part.pos - Vector2i(493, 361)) + Vector2(-56.0, 84.0) #$Visuals/TheseGuys/Pole1.to_local($Visuals/TheseGuys/Pole1.get_special_position_local()) + Vector2(-1615.0, -1070.0)
		$Visuals/TheseGuys/Pivot.rotation_degrees = part.rotation
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		single_step()


func engine_handle_inputs() -> void:
	
	if controller.is_action_just_pressed("a"):
		var responses = root.input_tracker.process_button("a", self)
		
		if responses.is_empty():
			$Sounds/Boing.play()
			root.input_tracker.perfect_loss.emit()
			
			$Visuals/TheseGuys/Pivot/Body1.play_animation(6, root.metronome.get_spb() * 1.5)

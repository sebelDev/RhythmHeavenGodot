class_name RvlDonkDonk extends GameEngine

var next_step: int = -1
var switch_step: int = -1

## -1 means none. 0 means donk donk. 1 means deet deet dah.
var rhythm: int = -1

func on_input(cue: InputTracker.Cue, result: int) -> void:
	
	$Sounds/ClonkPractice.play()
	
	if abs(result) < 3:
		
		$Visuals/Effect1B.play_animation(10, root.metronome.get_spb())
		$Visuals/Effect2B.play_animation(10, root.metronome.get_spb())
		
		$Visuals/Pole1.cancel_animation()
		
		$Visuals/Body0.play_animation(4, root.metronome.get_spb())
		$Visuals/Body1.play_animation(4, root.metronome.get_spb())
		$Visuals/Body2.play_animation(4, root.metronome.get_spb())
		
	else:
		print("Slip.")
		root.input_tracker.perfect_loss.emit()
		
		$Visuals/Body0.play_animation(5, root.metronome.get_spb())
		
		$Visuals/Body1.play_animation(4, root.metronome.get_spb())
		$Visuals/Pole1.play_animation(3, root.metronome.get_spb() * 2.0)
		
		$Visuals/Body2.play_animation(5, root.metronome.get_spb())


func on_miss(cue: InputTracker.Cue) -> void:
	
	$Sounds/Boing.play()
	root.input_tracker.perfect_loss.emit()
	
	$Visuals/Body0.play_animation(6, root.metronome.get_spb() * 1.5)
	$Visuals/Body2.play_animation(6, root.metronome.get_spb() * 1.5)


func c_switch(current_tick: int) -> void:
	
	switch_step = current_tick + 96
	
	if rhythm == 0:
		root.metronome.schedule_callable(switch_step, $Sounds/DonkDwonk1.play)
		root.metronome.schedule_callable(switch_step + 32, $Sounds/DonkDwonk2.play)
	else:
		root.metronome.schedule_callable(switch_step, $Sounds/DeetDeetDoot1.play)
		root.metronome.schedule_callable(switch_step + 32, $Sounds/DeetDeetDoot2.play)
		root.metronome.schedule_callable(switch_step + 64, $Sounds/DeetDeetDoot3.play)


func play_donker_premotion(donker: BXCADRenderer) -> void:
	
	if donker.playing_animation and donker.index not in [4, 5]:
		donker.play_animation(7, root.metronome.get_spb())


func create_input(tick: int, sound: AudioStreamPlayer = null) -> void:
	
	if sound != null:
		print("No sound?")
		root.metronome.schedule_callable(tick, sound.play)
	
	root.metronome.schedule_callable(tick, play_donker_premotion, [$Visuals/Body0])
	root.metronome.schedule_callable(tick, play_donker_premotion, [$Visuals/Body2])
	
	var cue = InputTracker.Cue.new(tick, on_input, on_miss, self)
	root.input_tracker.cues.append(cue)


func single_step() -> void:
	
	next_step += 96
	
	var sound_0
	var sound_1
	var sound_2
	
	if next_step - 96 != switch_step:
		if rhythm == 0:
			sound_0 = $Sounds/DonkDonk1
			sound_1 = $Sounds/DonkDonk2
		elif rhythm == 1:
			sound_0 = $Sounds/DeetDeetDuh1
			sound_1 = $Sounds/DeetDeetDuh2
			sound_2 = $Sounds/DeetDeetDuh3
	else:
		switch_step = -1
		if rhythm == 0:
			rhythm == 1
		else:
			rhythm == 0
	
	create_input(next_step, sound_0)
	create_input(next_step+32, sound_1)
	
	if rhythm == 1:
		create_input(next_step+64, sound_2)


func engine_process() -> void:
	
	# I KNEW IT I WAS RIGHT
	$Visuals/Body1.position = $Visuals/Pole1.to_local($Visuals/Pole1.get_special_position_local()) + Vector2(-1615.0, -1070.0)
	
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
			
			$Visuals/Body1.play_animation(6, root.metronome.get_spb() * 1.5)
			$Visuals/Pole1.play_animation(3, root.metronome.get_spb() * 2.0)

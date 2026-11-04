class_name RvlDonkDonk extends GameEngine

var next_step: int = -1
var switch_step: int = -1

## -1 means none. 0 means donk donk. 1 means deet deet dah.
var rhythm: int = -1

func c_switch(current_tick: int) -> void:
	
	switch_step = current_tick + 96
	
	if rhythm == 0:
		root.metronome.schedule_callable(switch_step, $Sounds/DonkDwonk1.play)
		root.metronome.schedule_callable(switch_step + 32, $Sounds/DonkDwonk2.play)
	else:
		root.metronome.schedule_callable(switch_step, $Sounds/DeetDeetDoot1.play)
		root.metronome.schedule_callable(switch_step + 32, $Sounds/DeetDeetDoot2.play)
		root.metronome.schedule_callable(switch_step + 64, $Sounds/DeetDeetDoot3.play)


func create_input(tick: int, sound: AudioStreamPlayer = null) -> void:
	
	if sound != null:
		print("No sound?")
		root.metronome.schedule_callable(tick, sound.play)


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
	
	if next_step < 0:
		return
	
	if root.metronome.tick >= next_step:
		single_step()

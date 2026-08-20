extends Chart

func initialise_game():
	
	bpm = 162


func run() -> void:
	
	var viewport = root.create_viewport(root.VIEWPORT_SIZE_MEGAMIX)
	var lockstep = root.load_engine("res://src/scenes/engines/ctr_lockstep/ctr_lockstep.tscn")
	viewport.add_child(lockstep)
	
	await rest(96)
	
	#region Cowbell countin
	lockstep.s_cowbell.play()
	await rest(96)
	lockstep.s_cowbell.play()
	await rest(96)
	
	for i in 4:
		lockstep.s_cowbell.play()
		await rest(48)
	#endregion
	
	#region Normal cue change
	lockstep.cue_hai.play()
	for i in 7:
		lockstep.cue_input(current_tick + 48, 0)
		await rest(48)
	
	for i in 3:
		lockstep.cue_input(current_tick + 48, 0)
		root.metronome.schedule_callable(current_tick + 48, lockstep.cue_hai.play)
		await rest(48)
	
	lockstep.cue_input(current_tick + 48, 0)
	root.metronome.schedule_callable(current_tick + 48, lockstep.cue_huh.play)
	lockstep.cue_input(current_tick + 72, 1)
	root.metronome.schedule_callable(current_tick + 72, lockstep.cue_hah.play)
	
	await rest(72)
	
	for i in 8:
		
		if i < 4:
			root.metronome.schedule_callable(current_tick + 48, lockstep.cue_hoop.play)
		lockstep.cue_input(current_tick + 48, 1)
		await rest(48)
	
	lockstep.cue_input(current_tick + 48, 1)
	await rest(24)
	
	for i in 2:
		root.metronome.schedule_callable(current_tick + 48, lockstep.cue_m.play)
		root.metronome.schedule_callable(current_tick + 72, lockstep.cue_ha.play)
		lockstep.cue_input(current_tick + 72, 1)
		
		if i == 2:
			root.metronome.schedule_callable(current_tick + 96, lockstep.cue_hai.play)
			lockstep.cue_input(current_tick + 96, 0)
			await rest(48)
		
		await rest(48)
	#endregion
	
	#region FAST cue change
	for i in 3:
		lockstep.cue_input(current_tick + 48, 0)
		root.metronome.schedule_callable(current_tick + 48, lockstep.cue_hai.play)
		await rest(48)
	
	lockstep.cue_input(current_tick + 48, 0)
	root.metronome.schedule_callable(current_tick + 48, lockstep.cue_huh.play)
	lockstep.cue_input(current_tick + 72, 1)
	root.metronome.schedule_callable(current_tick + 72, lockstep.cue_hah.play)
	
	await rest(72)
	
	for i in 2:
		
		if i < 4:
			root.metronome.schedule_callable(current_tick + 48, lockstep.cue_hoop.play)
		lockstep.cue_input(current_tick + 48, 1)
		await rest(48)
	
	lockstep.cue_input(current_tick + 48, 1)
	await rest(24)
	
	for i in 2:
		root.metronome.schedule_callable(current_tick + 48, lockstep.cue_m.play)
		root.metronome.schedule_callable(current_tick + 72, lockstep.cue_ha.play)
		lockstep.cue_input(current_tick + 72, 1)
		
		if i == 2:
			root.metronome.schedule_callable(current_tick + 96, lockstep.cue_hai.play)
			lockstep.cue_input(current_tick + 96, 0)
			await rest(48)
		
		await rest(48)
	
	for i in 7:
		lockstep.cue_input(current_tick + 48, 0)
		await rest(48)
	
	#endregion

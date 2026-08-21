extends Chart

func initialise_game():
	bpm = 100.0


func run() -> void:
	
	# Load the hoop trundling engine
	var viewport = root.create_viewport(Game.VIEWPORT_SIZE_GROOVE)
	var engine: GameEngine = root.load_engine("uid://dbgny5ip0utgf") as XciHoopTrundling
	viewport.add_child(engine)
	
	await rest(96)
	await rest(96)
	
	for i in 4:
		engine.spawn_cue(current_tick)
		await rest(48 * 4)
	
	for i in 4:
		engine.spawn_cue(current_tick)
		await rest(48 * 2)
	
	for i in 2:
		engine.spawn_cue(current_tick)
		await rest(48)
	
	for i in 8:
		engine.spawn_cue(current_tick)
		await rest(24)
	
	for i in 8:
		engine.spawn_cue(current_tick)
		await rest(12)
	
	await rest(96)
	
	# Fork lifter time
	engine.queue_free()
	engine = root.load_engine("uid://cqskclq1iqs05") as RvlForkLifter
	viewport.add_child(engine)
	
	for i in 8:
		engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(12)
	
	await rest(96)
	
	engine.queue_free()
	engine = root.load_engine("uid://dbgny5ip0utgf") as XciHoopTrundling
	viewport.add_child(engine)
	engine.spawn_cue(current_tick)
	
	await rest(48 * 4)
	
	engine.queue_free()
	engine = root.load_engine("uid://d34nlb7t00j1a") as RvlClappyTrio
	viewport.add_child(engine)
	
	engine.ready_cue(true)
	await rest(48)
	
	await engine.async_cue_input(self, current_tick, 24)
	
	await rest(48)
	
	engine.beat_animation()
	await rest(48)
	engine.beat_animation()
	await rest(48)
	engine.beat_animation()
	await rest(48)
	
	# Disc dog time
	engine.queue_free()
	engine = root.load_engine("uid://dy52f1phh4ju4") as XciDiscDog
	viewport.add_child(engine)
	
	engine.whistle_cue(current_tick)
	
	var lockstep = root.load_engine("res://src/scenes/engines/ctr_lockstep/ctr_lockstep.tscn") as CtrLockstep
	
	await rest(48 * 7)
	
	viewport.add_child(lockstep)
	viewport.move_child(lockstep, 0)
	
	await rest(48)
	lockstep.cue_m.play()
	await rest(24)
	lockstep.cue_ha.play()
	await rest(24)
	lockstep.cue_m.play()
	lockstep.cue_input(current_tick + 48, 0)
	await rest(24)
	lockstep.cue_ha.play()
	await rest(24)
	
	engine.queue_free()
	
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
	
	for i in 1:
		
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
	
	await rest(48)
	lockstep.accept_inputs = false
	await rest(48)
	
	# Disc dog time
	lockstep.queue_free()
	engine = root.load_engine("uid://dy52f1phh4ju4") as XciDiscDog
	viewport.add_child(engine)
	
	engine.whistle_cue(current_tick)
	await rest(48 * 4.5)
	engine.whistle_cue(current_tick)
	await rest(48 * 4.5)
	engine.whistle_cue(current_tick)

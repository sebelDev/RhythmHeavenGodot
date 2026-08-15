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
	
	# Fork lifter time
	engine.queue_free()
	engine = root.load_engine("uid://cqskclq1iqs05") as RvlForkLifter
	viewport.add_child(engine)
	
	for i in 8:
		engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(48 / 3)
	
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

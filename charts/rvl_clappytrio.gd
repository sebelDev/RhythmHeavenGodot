extends Chart

func initialise_game() -> void:
	
	bpm = 117.0


func run() -> void:
	
	# Load the fork lifter engine
	var viewport = root.create_viewport()
	var engine: RvlClappyTrio = root.load_engine("uid://d34nlb7t00j1a")
	viewport.add_child(engine)
	
	engine.ready_cue(true)
	await rest(96)
	await rest(48)
	
	await engine.async_cue_input(self, current_tick, 96)
	
	await rest(96)
	
	engine.beat_animation()
	await rest(48)
	engine.beat_animation()
	await rest(48)
	
	engine.ready_cue()
	await rest(48)
	await engine.async_cue_input(self, current_tick, 48)
	await rest(48)
	
	engine.beat_animation()
	await rest(48)
	engine.beat_animation()
	await rest(48)
	engine.beat_animation()
	await rest(48)
	engine.beat_animation()
	await rest(48)
	
	engine.ready_cue()
	await rest(48)
	await engine.async_cue_input(self, current_tick, 48)
	
	await rest(24)
	engine.ready_cue()
	await rest(48)
	await engine.async_cue_input(self, current_tick, 24)
	
	await rest(48)
	engine.beat_animation()

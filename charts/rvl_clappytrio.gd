extends Chart

func initialise_game() -> void:
	
	bpm = 117.0


func run() -> void:
	
	# Load the fork lifter engine
	var viewport = root.create_viewport()
	var engine: RvlClappyTrio = root.load_engine("uid://d34nlb7t00j1a")
	viewport.add_child(engine)
	
	await rest(96)
	await rest(48)
	
	await engine.async_cue_input(self, current_tick, 96)
	
	await rest(96)
	
	engine.beat_animation()
	await rest(48)
	engine.beat_animation()
	await rest(48)

extends Chart

func initialise_game() -> void:
	
	pass


func run() -> void:
	
	# Load the fork lifter engine
	var viewport = root.create_viewport()
	var engine: RvlForkLifter = root.load_engine("uid://cqskclq1iqs05")
	viewport.add_child(engine)
	
	await rest_until(528)
	
	engine.flick_food(current_tick)
	await rest(96)
	await rest(96)
	
	engine.flick_food(current_tick)
	await rest(96)
	await rest(48)

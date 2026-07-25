extends Chart

func initialise_game() -> void:
	
	bpm = 130.0


func run() -> void:
	
	# Load the fork lifter engine
	var viewport = root.create_viewport()
	var engine: RvlForkLifter = root.load_engine("uid://cqskclq1iqs05")
	viewport.add_child(engine)
	
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(96)
	await rest(96)
	engine.eat_food()
	await rest(96)
	
	await rest(24)
	engine.ready_finger(RvlForkLifter.FoodType.PEA)
	await rest(24)
	
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	
	await rest(24 * 4)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	for i in 8:
		engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(12)
	
	await rest(96)
	
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	await rest(96)
	await rest(96)
	engine.eat_food()
	
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	await rest(96)
	
	for i in 8:
		engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(12)
	
	await rest(96)
	
	for i in 8:
		engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(48 / 3)
	
	#region
	await rest(96)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(12)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(48)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(12)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(12)
	#endregion
	
	await rest(96)
	await rest(96)
	engine.eat_food()
	
	await rest(48)
	await rest(24)
	
	for i in 48:
		engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(randi_range(24, 48))

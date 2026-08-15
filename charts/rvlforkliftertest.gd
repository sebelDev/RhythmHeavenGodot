extends Chart

func initialise_game() -> void:
	
	bpm = 130.0


func run() -> void:
	
	# Load the fork lifter engine
	var viewport = root.create_viewport()
	var engine: GameEngine = root.load_engine("uid://cqskclq1iqs05") as RvlForkLifter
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
	
	engine.eat_food()
	for i in 8:
		engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(12)
	engine.next_food = RvlForkLifter.FoodType.BURGER_TOP
	
	await rest(96)
	
	engine.eat_food()
	
	#region Burger test
	await rest(48)
	engine.next_food = RvlForkLifter.FoodType.BURGER_MIDDLE
	engine.flick_food(current_tick, RvlForkLifter.FoodType.BURGER_TOP)
	await rest(32)
	engine.next_food = RvlForkLifter.FoodType.BURGER_BOTTOM
	engine.flick_food(current_tick, RvlForkLifter.FoodType.BURGER_MIDDLE)
	await rest(32)
	engine.next_food = RvlForkLifter.FoodType.PEA
	engine.flick_food(current_tick, RvlForkLifter.FoodType.BURGER_BOTTOM)
	await rest(32)
	
	await rest(96)
	await rest(48)
	engine.eat_food()
	#endregion
	
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	await rest(96)
	await rest(48)
	
	engine.queue_free()
	engine = root.load_engine("uid://dbgny5ip0utgf") as XciHoopTrundling
	viewport.add_child(engine)
	engine.spawn_cue(current_tick)
	
	await rest(48 * 3)
	
	engine.queue_free()
	engine = root.load_engine("uid://cqskclq1iqs05") as RvlForkLifter
	viewport.add_child(engine)
	engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)

extends Chart

func initialise_game() -> void:
	
	pass


func run() -> void:
	
	root.change_engine("uid://cqskclq1iqs05")
	
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(96)
	await rest(96)
	await rest(96)
	
	await rest(24)
	root.engine.ready_finger(RvlForkLifter.FoodType.PEA)
	await rest(24)
	
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(24)
	
	await rest(24 * 4)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	for i in 8:
		root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(12)
	
	await rest(96)
	
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	await rest(96)
	await rest(96)
	
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	await rest(96)
	
	for i in 8:
		root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(12)
	
	await rest(96)
	
	for i in 8:
		root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
		await rest(48 / 3)
	
	await rest(96)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(12)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(48)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(12)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	await rest(12)

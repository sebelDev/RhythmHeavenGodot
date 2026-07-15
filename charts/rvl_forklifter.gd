extends Chart

func initialise_game() -> void:
	
	pass


func run() -> void:
	
	root.change_engine("uid://cqskclq1iqs05")
	
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	rest(96)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	
	rest(96)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)
	rest(96)
	root.engine.flick_food(current_tick, RvlForkLifter.FoodType.PEA)

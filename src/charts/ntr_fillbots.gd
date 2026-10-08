extends Chart


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/ntr_fillbots/ntr_fillbots.tscn")


func get_first_engine() -> GameEngine:
	
	return preloads.instantiate()


func run() -> void:
	
	var engine = get_first_engine() as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	await rest_b(9)
	
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_b(4)
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_b(4)
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_b(4)
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_until(engine.c_spawn_big_robot(current_tick))

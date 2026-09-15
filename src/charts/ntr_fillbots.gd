extends Chart


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/ntr_fillbots/ntr_fillbots.tscn")


func load_first_engine() -> GameEngine:
	
	return preloads.instantiate()


func run() -> void:
	
	var engine = load_first_engine() as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	
	await rest_b(2)
	engine.multibutton_test(current_tick)
	
	for i in 16:
		await rest_b(4)
		engine.multibutton_test(current_tick)

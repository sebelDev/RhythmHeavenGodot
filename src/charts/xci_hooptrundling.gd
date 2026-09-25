extends Chart

func load_first_engine() -> GameEngine:
	
	var engine = preloads.instantiate()
	return engine


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn")


func run() -> void:
	
	var engine = load_first_engine() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	await rest_b(4)
	print("Here we go! Hoop Trundling!")
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	
	engine.spawn_hoop(current_tick, [true, true, false, false])
	await rest_b(4)
	
	engine.spawn_hoop(current_tick, [false, true, false, true])
	await rest_b(4)
	
	engine.spawn_hoop(current_tick)
	await rest_b(4)

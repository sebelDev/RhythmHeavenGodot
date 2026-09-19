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
	
	engine.bubbles = [false, true, false, true]
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	
	engine.bubbles = [true, true, false, false]
	engine.spawn_hoop(current_tick)
	await rest(72)
	engine.bubbles = [true, true, false, false]
	engine.spawn_hoop(current_tick)
	await rest(24)
	
	await rest_b(4)
	engine.bubbles = [false, false, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(2)
	await rest(24)
	engine.bubbles = [false, false, false, false]
	engine.spawn_hoop(current_tick)
	engine.bubbles = [false, false, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(2)
	await rest(24)
	engine.bubbles = [false, false, false, false]
	engine.spawn_hoop(current_tick)

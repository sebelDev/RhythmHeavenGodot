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
	
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	
	await rest_b(2)
	engine.bubbles = [false, true, false, true, false]
	await rest_b(2)
	engine.spawn_hoop(current_tick)
	engine.bubbles = [false, false, false, true, true]
	await rest_b(2)
	engine.spawn_hoop(current_tick)

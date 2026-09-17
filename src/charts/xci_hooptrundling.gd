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
	
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	await rest(72)
	engine.spawn_hoop(current_tick)
	await rest_b(2)
	engine.spawn_hoop(current_tick)
	
	await rest(72)
	
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.bubbles = [false, true, false, true]
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	
	engine.bubbles = [true, true, false, false]
	engine.spawn_hoop(current_tick)
	await rest(72)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	await rest(24)
	engine.spawn_hoop(current_tick)
	
	await rest_b(4)
	engine.bubbles = [false, false, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.bubbles = [true, true, false, false]
	engine.spawn_hoop(current_tick)
	
	await rest_b(4)
	print('RNG part starts now.')
	
	for x in 99:
		
		var patterns = [
			[false, false, false, false],
			[true, true, false, false],
			[false, true, false, true],
		]
		engine.bubbles = patterns.pick_random()
		engine.spawn_hoop(current_tick)
		
		await rest(randi_range(2, 8) * 24)

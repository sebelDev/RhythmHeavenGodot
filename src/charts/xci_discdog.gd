extends Chart

func load_first_engine() -> GameEngine:
	
	var engine = preloads.instantiate()
	return engine


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/xci_discdog/xci_discdog.tscn")


func run() -> void:
	
	var engine = load_first_engine() as XciDiscDog
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	
	await rest_b(2)
	
	engine.throw_disc(current_tick)
	await rest_b(8)
	engine.throw_disc(current_tick)
	await rest_b(16)
	engine.throw_disc(current_tick)

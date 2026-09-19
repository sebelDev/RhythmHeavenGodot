extends Chart

func load_first_engine() -> GameEngine:
	
	var engine = load("res://src/scenes/engines/xci_feedingthebeast/xci_feedingthebeast.tscn").instantiate()
	return engine


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/xci_feedingthebeast/xci_feedingthebeast.tscn")


func run() -> void:
	
	var engine = load_first_engine()
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	for i in 16:
		await rest_b(2)
		print("e")

extends Chart


func load_first_engine() -> GameEngine:
	
	var engine = preloads.instantiate()
	return engine


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/rvl_doubledate/double_date.tscn")


func run() -> void:
	
	var engine = load_first_engine() as RvlDoubleDate
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)

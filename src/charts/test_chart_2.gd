extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_fruitflex/fruit_flex.tscn"


func setup() -> void:
	
	preloads = {
		"spotlight": load("res://src/scenes/engines/xci_backupspotlight/backup_spotlight.tscn"),
		"fruitflex": load("res://src/scenes/engines/xci_fruitflex/fruit_flex.tscn"),
	}


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciFruitFlex
	
	await rest_b(2)
	
	engine.c_apple(current_tick)
	
	await rest_b(4)
	
	engine.c_apple(current_tick, true)
	await rest_b(2)
	engine.c_apple(current_tick, true)
	await rest_b(2)
	engine.c_lemon(current_tick)
	await rest_b(2)
	engine.c_apple(current_tick, true)
	await rest_b(2)
	engine.c_lemon(current_tick)
	
	await rest_b(4)
	
	engine.queue_free()
	engine = preloads["spotlight"].instantiate() as XciBackupSpotlight
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	print("Testing posing with countout")
	engine.c_start_posing(current_tick)
	await rest_b(5)
	engine.c_countout(current_tick)
	
	await rest_b(7)
	print("Testing dance with countout")
	engine.c_start_dance(current_tick)
	await rest_b(5)
	engine.c_countout(current_tick)
	
	print("Testing posing into dancing with countout")
	await rest_b(5)
	engine.c_start_posing(current_tick)
	await rest_b(4)
	engine.c_start_dance(current_tick)
	root.input_tracker.set_skill_star(current_tick, 96)
	await rest_b(1)
	engine.c_countout(current_tick)
	
	await rest_b(5)
	print("Testing dancing into posing with countout")
	engine.c_start_dance(current_tick)
	await rest_b(4)
	engine.c_start_posing(current_tick)
	await rest_b(5)
	engine.c_countout(current_tick)
	await rest_b(5)
	
	print("Testing flashy moves")
	engine.c_flashy_move(current_tick)
	await rest_b(4)
	engine.c_flashy_move(current_tick)
	await rest_b(2)
	engine.c_flashy_move(current_tick)
	await rest_b(2)
	
	print("Testing dancing + flashy moves into posing + flashy moves")
	engine.c_start_dance(current_tick)
	await rest_b(4)
	engine.c_flashy_move(current_tick)
	await rest_b(6)
	engine.c_flashy_move(current_tick)
	await rest_b(2)
	
	engine.c_start_posing(current_tick)
	await rest_b(4)
	engine.c_flashy_move(current_tick)
	await rest_b(7)
	engine.c_countout(current_tick)
	
	await rest_b(5)
	root.input_tracker.set_skill_star(current_tick, current_tick+96)
	engine.c_flashy_move(current_tick)

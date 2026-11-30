extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_sweeperstar/sweeperstar.tscn"


func setup():
	
	preloads = {
		"sweeperstar": load("res://src/scenes/engines/xci_sweeperstar/sweeperstar.tscn"),
		"boardmeeting": load("res://src/scenes/engines/rvl_boardmeeting/board_meeting_type_00.tscn"),
	}


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciSweeperStar
	engine.sweep_voice_offset = -4
	
	await rest_until_b(4)
	engine.c_start_sweeping(current_tick)
	await rest_until_b(13)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(18)
	engine.c_stop_sweeping(current_tick)
	await rest_b(4)
	engine.queue_free()
	
	engine = preloads["boardmeeting"].instantiate() as RvlBoardMeeting
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_start_spin(current_tick)
	await rest_b(4)
	engine.c_stop(current_tick)
	await rest_b(4)
	engine.c_start_spin(current_tick)
	await rest_b(4)
	engine.c_stop(current_tick, 24)
	await rest_b(2)
	
	engine = preloads["sweeperstar"].instantiate() as XciSweeperStar
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_start_sweeping(current_tick)
	await rest_until_b(45)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(49)
	engine.c_triple_sweep(current_tick)
	await rest_b(1)
	engine.c_stop_sweeping(current_tick)
	await rest_b(4)

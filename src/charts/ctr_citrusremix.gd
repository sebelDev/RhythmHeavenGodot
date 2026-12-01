extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_sweeperstar/sweeperstar.tscn"


func setup():
	
	preloads = {
		"sweeperstar": load("res://src/scenes/engines/xci_sweeperstar/sweeperstar.tscn"),
		"boardmeeting": load("res://src/scenes/engines/rvl_boardmeeting/board_meeting_type_00.tscn"),
		"flutterspeed": load("res://src/scenes/engines/xci_flutterspeed/flutterspeed.tscn"),
		"tambourine": load("res://src/scenes/engines/rvl_tambourine/tambourine_type_00.tscn"),
		"flockstep": load("res://src/scenes/engines/rvl_flockstep/flockstep.tscn"),
	}


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciSweeperStar
	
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
	
	engine.queue_free()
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
	await rest_b(3)
	await rest(24)
	
	engine.queue_free()
	engine = preloads["boardmeeting"].instantiate() as RvlBoardMeeting
	engine.root = root
	engine.auto_beat = false
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_all_spin()
	
	await rest(24)
	engine.c_stop(current_tick, 96)
	await rest_until_b(62)
	
	engine.c_prepare()
	engine.auto_beat = true
	await rest_b(1)
	engine.c_all_spin()
	await rest_b(1)
	engine.c_all_stop_onbeat(current_tick)
	
	await rest_until_b(69)
	
	#region Trolling
	engine.queue_free()
	engine = preloads["flutterspeed"].instantiate() as XciFlutterSpeed
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_dragonfly(current_tick)
	await rest_b(4)
	engine.c_dragonfly(current_tick)
	await rest_until_b(77)
	await rest(24)
	
	engine.queue_free()
	engine = preloads["sweeperstar"].instantiate() as XciSweeperStar
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	engine.c_triple_sweep(current_tick-24)
	await rest_b(2); await rest(24)
	engine.c_spin(current_tick)
	await rest_b(6)
	
	engine.queue_free()
	engine = preloads["tambourine"].instantiate() as RvlTambourine
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	await rest_until(engine.c_pattern(current_tick, "a bbb ", 24))
	await rest_b(1)
	
	engine.queue_free()
	engine = preloads["flockstep"].instantiate() as RvlFlockStep
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_jump(current_tick)
	engine.all_birds_beat()
	await rest_b(1)
	engine.all_birds_beat()
	await rest_b(3)
	
	engine.c_jump(current_tick)
	engine.all_birds_beat()
	await rest_b(1)
	engine.all_birds_beat()
	await rest_b(3)
	#endregion

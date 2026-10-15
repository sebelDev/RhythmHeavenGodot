extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/ntr_gleeclub/gleeclub.tscn"


func setup():
	
	preloads = {
		"hooptrundling": load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn"),
		"fillbots": load("res://src/scenes/engines/ntr_fillbots/ntr_fillbots.tscn"),
		"gleeclub": load(first_engine),
		"lightningbolting": load("res://src/scenes/engines/xci_lightningbolting/lightningbolting.tscn")
	}


func run(engine: GameEngine = null) -> void:
	
	engine = engine as NtrGleeClub
	root.metronome.swing = 32
	await rest_b(4)
	
	engine.c_open(current_tick, 96, [1, 5, 8])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	await rest_b(4)
	
	for i in 2:
		#root.metronome.swing = 32
		engine.c_togethernow(current_tick, [0, 4, 7])
		await rest_b(4)
		engine.c_togethernow(current_tick, [0, 0, 0])
		await rest_b(4)
	
	engine.c_open(current_tick, 96, [6, 4, 0])
	await rest_b(6)
	engine.c_allclose(current_tick)
	
	await rest_b(2)
	
	engine.c_open(current_tick, 48, [0, 1, 2])
	await rest(32)
	engine.c_close(current_tick, 48)
	await rest(16)
	await rest_b(6)
	engine.c_open(current_tick, 96, [0, 4, 7])
	await rest_b(3)
	engine.c_close(current_tick, 96)
	await rest_b(3)
	
	engine.c_togethernow(current_tick, [0, 4, 7], true, false)
	
	await rest_b(3)
	
	# Change to hoop trundling
	engine.queue_free()
	engine = preloads["hooptrundling"].instantiate() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	
	# Change to glee club
	engine.queue_free()
	engine = preloads["gleeclub"].instantiate() as NtrGleeClub
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.choir_kid_open(0, 0)
	engine.choir_kid_open(1, 4)
	engine.choir_kid_open(2, 7)
	await rest_b(1)
	engine.c_close(current_tick, 48)
	await rest_b(3)
	
	# Change to fillbots
	engine.queue_free()
	engine = preloads["fillbots"].instantiate() as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	engine.controller.enabled = false
	
	engine.c_spawn_robot(current_tick)
	
	await rest_b(2)
	engine.controller.enabled = true
	await rest_b(2)
	await rest(36)
	engine.controller.enabled = false
	await rest(12)
	
	# Change to glee club
	engine.queue_free()
	engine = preloads["gleeclub"].instantiate() as NtrGleeClub
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_open(current_tick, 48, [0, 4, 7])
	await rest_b(2)
	engine.c_allclose(current_tick, true)
	root.input_tracker.set_skill_star(current_tick, 48)
	
	await rest_b(2)
	
	# Change to fillbots
	engine.queue_free()
	engine = preloads["lightningbolting"].instantiate() as XciLightningBolting
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_yellow_cloud(current_tick - 48, 3)
	
	await rest_b(5)
	engine.c_purple_cloud(current_tick, 3)
	await rest_b(4)

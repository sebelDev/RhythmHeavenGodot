extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/xci_lightningbolting/lightningbolting.tscn"


func setup() -> void:
	
	preloads = {
		"lightningbolting": load("res://src/scenes/engines/xci_lightningbolting/lightningbolting.tscn"),
		"gleeclub": load("res://src/scenes/engines/ntr_gleeclub/gleeclub.tscn"),
		"doubledate": load("res://src/scenes/engines/rvl_doubledate/double_date.tscn"),
		"hooptrundling": load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn"),
		"ribbitrocket": load("res://src/scenes/engines/xci_ribbitrocket/ribbit_rocket.tscn")
	}


func run(engine: GameEngine = null) -> void:
	
	root.metronome.swing = 32
	engine = engine as XciLightningBolting
	
	#region Intro
	await rest_b(16)
	engine.c_purple_cloud(current_tick)
	await rest_b(3)
	engine.c_purple_cloud(current_tick)
	await rest_b(3)
	engine.c_purple_cloud(current_tick, 5)
	
	await rest_b(12)
	
	# Cut to glee club with all choir kids singing
	engine.queue_free()
	engine = preloads.get("gleeclub").instantiate() as NtrGleeClub
	engine.next_player_note = 10
	
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.choir_kid_open(0, 3)
	engine.choir_kid_open(1, 7)
	
	await rest_b(1)
	engine.c_close(current_tick, 48)
	
	await rest_b(3)
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	await rest_b(5)
	
	engine.c_togethernow(current_tick, [4, 9, 16], false)
	await rest_b(4)
	
	# Cut to lightning bolting
	engine.queue_free()
	engine = preloads.get("lightningbolting").instantiate() as XciLightningBolting
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	await rest_b(2)
	engine.c_yellow_cloud(current_tick)
	await rest_b(3)
	engine.c_yellow_cloud(current_tick)
	await rest_b(3)
	engine.c_yellow_cloud(current_tick)
	await rest_b(3)
	engine.c_purple_cloud(current_tick, 2)
	await rest_b(7)
	
	# Cut to glee club with all choir kids singing
	engine.queue_free()
	engine = preloads.get("gleeclub").instantiate() as NtrGleeClub
	engine.next_player_note = 10
	
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.choir_kid_open(0, 3)
	engine.choir_kid_open(1, 7)
	
	await rest_b(1)
	engine.c_close(current_tick, 48)
	
	await rest_b(3)
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	await rest_b(5)
	engine.c_togethernow(current_tick, [4, 9, 16], false)
	#endregion
	
	#region First straight tempo part
	await rest_b(6)
	
	root.metronome.swing = 24
	root.input_tracker.set_skill_star(current_tick, 96+24)
	engine.c_togethernow(current_tick, [4, 9, 16], false)
	await rest_b(4)
	engine.c_togethernow(current_tick, [4, 9, 16], false)
	await rest_b(4)
	engine.c_togethernow(current_tick, [4, 9, 16], false)
	await rest_b(4)
	
	# Cut to lightning bolting
	engine.queue_free()
	engine = preloads.get("lightningbolting").instantiate() as XciLightningBolting
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_yellow_cloud(current_tick)
	
	await rest_b(4)
	
	engine.c_purple_cloud(current_tick, 3)
	
	await rest_b(7)
	engine.c_yellow_cloud(current_tick, 3)
	
	await rest_b(8)
	#endregion
	
	root.metronome.swing = 32
	
	# Cut to double date
	engine.queue_free()
	engine = preloads.get("doubledate").instantiate() as RvlDoubleDate
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	engine.beat_animation()
	
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_football(current_tick)
	await rest_b(4)
	
	# Cut to lightning bolting
	engine.queue_free()
	engine = preloads.get("lightningbolting").instantiate() as XciLightningBolting
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_purple_cloud(current_tick)
	await rest_b(4)
	engine.c_purple_cloud(current_tick, 3)
	await rest_b(8)
	
	# Cut to double date
	engine.queue_free()
	engine = preloads.get("doubledate").instantiate() as RvlDoubleDate
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.beat_animation()
	
	engine.c_football(current_tick)
	await rest_b(4)
	engine.c_basketball(current_tick)
	await rest_b(3)
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(4)
	engine.c_basketball(current_tick)
	await rest_b(3)
	
	# Cut to lightning bolting
	engine.queue_free()
	engine = preloads.get("lightningbolting").instantiate() as XciLightningBolting
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_purple_cloud(current_tick)
	await rest_b(4)
	engine.c_purple_cloud(current_tick, 3)
	await rest_b(8)
	
	engine.c_yellow_cloud(current_tick, 3)
	
	await rest_b(8)
	
	#endregion
	
	#region "Serious" part
	# Cut to glee club with all choir kids singing
	engine.queue_free()
	engine = preloads.get("gleeclub").instantiate() as NtrGleeClub
	engine.next_player_note = 10
	
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.choir_kid_open(0, 3)
	engine.choir_kid_open(1, 7)
	
	await rest_b(1)
	engine.c_close(current_tick, 48)
	
	await rest_b(4)
	
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	
	await rest_until_b(188)
	
	engine.c_togethernow(current_tick, [4, 9, 16], false)
	
	await rest_until_b(192)
	
	engine.queue_free()
	engine = preloads.get("ribbitrocket").instantiate() as XciRibbitRocket
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_spawn_tadpole(current_tick)
	await rest_b(3)
	engine.c_spawn_frog(current_tick, 2)
	await rest_b(4)
	engine.c_spawn_tadpole(current_tick)
	await rest_b(3)
	engine.c_spawn_frog(current_tick, 2)
	await rest_b(3)
	engine.c_spawn_frog(current_tick, 2)
	
	await rest_until_b(210)
	
	#endregion

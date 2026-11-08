extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_backupspotlight/backup_spotlight.tscn"



func setup():
	
	preloads = {
		"backupspotlight": load("res://src/scenes/engines/xci_backupspotlight/backup_spotlight.tscn"),
		"ribbitrocket": load("res://src/scenes/engines/xci_ribbitrocket/ribbit_rocket.tscn"),
	}


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciBackupSpotlight
	
	root.woodblock.play()
	await rest_b(2)
	root.woodblock.play()
	await rest_b(2)
	
	root.woodblock.play()
	await rest_b(1)
	root.woodblock.play()
	await rest_b(1)
	root.woodblock.play()
	engine.c_start_posing(current_tick)
	await rest_b(1)
	root.woodblock.play()
	await rest_b(1)
	
	await rest_b(8)
	engine.c_start_dance(current_tick)
	await rest_b(19)
	engine.c_countout(current_tick)
	await rest_b(4)
	
	engine.queue_free()
	engine = preloads.get("ribbitrocket").instantiate()
	engine = engine as XciRibbitRocket
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(3)
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(2)
	engine.c_spawn_frog(current_tick, 2)
	await rest_b(1)
	engine.c_spawn_frog(current_tick, 3)
	await rest_b(1)
	engine.c_spawn_frog(current_tick, 3)
	await rest_b(1)
	engine.c_spawn_frog(current_tick, 3)
	await rest_b(1)

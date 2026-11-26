extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_flutterspeed/flutterspeed.tscn"


func setup():
	
	preloads = {
		"taptroupe": load("res://src/scenes/engines/rvl_taptroupe/tap_troupe.tscn")
	}


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciFlutterSpeed
	
	await rest_b(2)
	await rest(24)
	
	engine.c_butterfly(current_tick, 72, true)
	
	await rest_b(6)
	
	engine.c_butterfly(current_tick, 72, true)
	
	await rest_b(24)
	engine.c_butterfly(current_tick, 72, true)
	await rest_b(4)
	engine.c_butterfly(current_tick, 72, true)
	await rest_b(4)
	engine.c_butterfly(current_tick, 72, true)
	await rest_b(4)
	engine.c_butterfly(current_tick, 72, true)
	await rest_b(4)
	engine.c_butterfly(current_tick, 72, true)
	await rest_b(4)
	engine.c_butterfly(current_tick, 72, true)
	await rest_b(4)
	engine.c_butterfly(current_tick, 72, true)
	
	await rest_b(6)
	await rest(24)
	
	engine.queue_free()
	engine = preloads["taptroupe"].instantiate() as RvlTapTroupe
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	engine.root = root
	
	root.countin_3.play()
	await rest_b(1)
	root.countin_4.play()
	engine.next_step = current_tick
	await rest_b(4)
	engine.c_switch_rhythm(current_tick, 7)

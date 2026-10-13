extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/ntr_gleeclub/gleeclub.tscn"


func setup():
	
	preloads = {
		"hooptrundling": load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn"),
	}


func run(engine: GameEngine = null) -> void:
	
	root.metronome.swing = 32
	await rest_b(4)
	
	engine.c_open(current_tick, 96, [])
	await rest_b(1)
	engine.c_close(current_tick, 96, [])
	await rest_b(4)
	
	engine.c_togethernow(current_tick)
	await rest_b(4)
	engine.c_togethernow(current_tick, false)
	await rest_b(4)
	root.metronome.swing = 24
	engine.c_togethernow(current_tick, false)
	await rest_b(4)
	
	engine.c_open(current_tick, 96, [])
	await rest_b(6)
	engine.c_allclose(current_tick)
	
	await rest_b(2)
	
	# Change to hoop trundling
	engine.queue_free()
	engine = preloads["hooptrundling"].instantiate() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	await rest_b(1)
	engine.bubbles = [true, true, false, false]
	engine.c_spawn_hoop(current_tick)
	await rest_b(1)
	engine.c_spawn_hoop(current_tick)
	await rest_b(3)

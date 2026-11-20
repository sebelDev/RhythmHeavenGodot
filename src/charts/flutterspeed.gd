extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_flutterspeed/flutterspeed.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciFlutterSpeed
	
	await rest_b(3)
	await rest(24)
	engine.c_hopper(current_tick)
	
	await rest_b(4)
	engine.c_hopper(current_tick)
	
	await rest(24)
	await rest_b(4)
	
	engine.c_butterfly(current_tick, 36, true)
	
	# Here
	await rest_b(3)
	engine.c_hopper(current_tick)
	
	await rest_b(4)
	engine.c_hopper(current_tick)
	
	await rest_b(4)
	
	engine.c_dragonfly(current_tick, 48, true)
	
	await rest_b(6)
	engine.c_hopper(current_tick)
	await rest(24)
	engine.c_butterfly(current_tick)
	await rest_b(1)
	await rest(24)
	engine.c_dragonfly(current_tick, 48)

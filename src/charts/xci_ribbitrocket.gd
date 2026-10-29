extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_ribbitrocket/ribbit_rocket.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciRibbitRocket
	
	engine.c_spawn_frog(current_tick)
	
	await rest_b(8)
	
	engine.c_spawn_frog(current_tick)
	
	await rest_b(5)
	
	engine.c_spawn_frog(current_tick)
	
	await rest_b(5)
	
	engine.c_spawn_tadpole(current_tick)

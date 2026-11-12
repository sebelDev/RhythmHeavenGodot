extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_screwbotfactory/screwbot_factory_type_00.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlScrewbotFactory
	
	await rest_b(1)
	engine.c_crane_lower()
	await rest_b(2)
	engine.c_crane_grab_grey(current_tick)
	await rest_b(2)
	engine.c_crane_place(current_tick)
	
	await rest_b(1)
	engine.c_crane_lower()
	await rest_b(2)
	engine.c_crane_grab_white(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	await rest_b(1)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_white(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	await rest_b(1)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_white(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	await rest_b(2)
	engine.conveyor_moving = true

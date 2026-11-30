extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_germaerobics/germ_aerobics.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciGermAerobics
	
	await rest_b(18)
	engine.c_start_aerobics(current_tick)
	await rest_b(30)
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(26)
	engine.c_start_aerobics(current_tick)
	await rest_b(14)
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(6)
	
	engine.c_start_aerobics(current_tick)
	await rest_b(10)
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(14)
	engine.c_start_aerobics(current_tick)
	await rest_until_b(128)
	
	engine.c_start_slow_aerobics(current_tick)
	await rest_until_b(162)
	engine.c_start_aerobics(current_tick)
	await rest_until_b(176)
	engine.c_stop_aerobics(current_tick)
	await rest_until_b(182)
	
	engine.c_start_aerobics(current_tick)
	await rest_until_b(212)
	engine.c_start_slow_aerobics(current_tick)
	await rest_until_b(238)
	engine.c_start_aerobics(current_tick)
	await rest_until_b(246)
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(6)
	engine.c_start_aerobics(current_tick)
	await rest_until_b(268)
	engine.c_stop_aerobics(current_tick)
	
	print("End")

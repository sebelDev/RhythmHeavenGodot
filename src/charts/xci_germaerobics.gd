extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_germaerobics/germ_aerobics.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciGermAerobics
	
	await rest_b(2)
	engine.c_stop_aerobics(current_tick)
	await rest_b(4)
	engine.c_stop_aerobics(current_tick)
	
	await rest_b(12)
	engine.c_start_aerobics(current_tick)
	await rest_b(30)
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(26)
	engine.c_start_aerobics(current_tick)
	await rest_b(14)
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(6)
	
	print('And hack')
	engine.c_start_aerobics(current_tick)
	await rest_b(10)
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(14)
	engine.c_start_aerobics(current_tick)
	
	await rest_b(12)
	engine.c_stop_aerobics(current_tick)
	
	await rest_b(4)
	engine.c_fast(current_tick)

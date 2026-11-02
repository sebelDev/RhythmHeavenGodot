extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_germaerobics/germ_aerobics_2.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciGermAerobics
	
	await rest_b(4)
	
	engine.c_start_slow_aerobics(current_tick)
	
	await rest_b(8)
	
	engine.c_start_aerobics(current_tick)
	
	await rest_b(4)
	engine.c_fast(current_tick)
	await rest_b(3)
	engine.c_fast(current_tick)
	await rest_b(4)
	engine.c_fast(current_tick)
	
	await rest_b(4)
	
	engine.c_start_slow_aerobics(current_tick)
	await rest_b(6)
	engine.c_fast(current_tick)
	
	await rest_b(12)
	engine.c_start_aerobics(current_tick)

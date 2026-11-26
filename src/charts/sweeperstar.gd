extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_sweeperstar/sweeperstar_2.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciSweeperStar
	
	await rest_b(2)
	engine.c_start_sweeping(current_tick)
	await rest_b(4)
	engine.c_spin(current_tick)
	await rest_b(10)
	engine.c_stop_sweeping(current_tick)
	
	await rest_b(2)
	engine.c_spin(current_tick)
	await rest_b(4)
	engine.c_spin(current_tick)
	await rest_b(5)
	engine.c_triple_sweep(current_tick)
	await rest_b(4)
	engine.c_triple_sweep(current_tick)
	await rest_b(3)
	engine.c_start_sweeping(current_tick)
	
	await rest_b(4)
	engine.c_spin(current_tick)
	await rest_b(5)
	engine.c_triple_sweep(current_tick)
	await rest_b(8)
	engine.c_triple_sweep(current_tick)
	await rest_b(4)
	engine.c_triple_sweep(current_tick)
	await rest_b(1)
	engine.c_stop_sweeping(current_tick)
	
	await rest_b(6)
	engine.c_start_sweeping(current_tick)
	await rest_b(2)
	engine.c_spin(current_tick)

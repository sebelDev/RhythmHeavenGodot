extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_sweeperstar/sweeperstar_2.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciSweeperStar
	
	# Beginning spins
	await rest_until_b(8-2)
	engine.c_spin(current_tick)
	await rest_until_b(16-2)
	engine.c_spin(current_tick)
	await rest_until_b(24-2)
	engine.c_spin(current_tick)
	await rest_until_b(30-2)
	engine.c_spin(current_tick)
	await rest_until_b(34)
	
	# Start
	engine.c_start_sweeping(current_tick)
	await rest_until_b(47)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(63)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(79)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(95)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(111)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(127)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(132-2)
	engine.c_spin(current_tick)
	await rest_until_b(136)
	
	# Stop
	engine.c_stop_sweeping(current_tick)
	await rest_until_b(142)
	engine.c_start_sweeping(current_tick)
	await rest_until_b(147)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(159)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(163)
	engine.c_triple_sweep(current_tick)
	await rest_b(3)
	engine.c_spin(current_tick)
	await rest_until_b(175)
	
	# Main melody
	engine.c_triple_sweep(current_tick)
	await rest_until_b(184-2)
	engine.c_spin(current_tick)
	await rest_until_b(191)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(200-2)
	engine.c_spin(current_tick)
	
	await rest_until_b(207)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(216-2)
	engine.c_spin(current_tick)
	await rest_until_b(223)
	engine.c_triple_sweep(current_tick)
	await rest_until_b(228-2)
	
	engine.c_spin(current_tick)
	await rest_b(4)
	engine.c_spin(current_tick)
	await rest_until_b(239)
	
	engine.c_triple_sweep(current_tick)
	await rest_until_b(244-2)
	engine.c_spin(current_tick)
	
	await rest_until_b(248)
	engine.c_stop_sweeping(current_tick)

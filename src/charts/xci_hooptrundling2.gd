extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciHoopTrundling
	
	await rest_until_b(17)
	
	# Start
	engine.c_spawn_hoop(current_tick, [true, true, false, false])
	await rest_until_b(20)
	
	engine.c_spawn_hoop(current_tick)
	await rest_until(22.5*48)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(24)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(28)
	
	engine.c_spawn_hoop(current_tick, [false, false, false, false])
	await rest_until_b(32)
	engine.c_spawn_hoop(current_tick, [false, true, false, true])
	await rest_until_b(36)
	
	# After start
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(40)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(44)
	engine.c_spawn_hoop(current_tick, [false, false, false, false])
	await rest_until_b(47)
	engine.c_spawn_hoop(current_tick, [false, true, false, true])
	
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(52)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(56)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(60)
	engine.c_spawn_hoop(current_tick, [false, false, false, false])
	await rest_until_b(63)
	engine.c_spawn_hoop(current_tick, [false, true, true, true])
	await rest_until_b(68)
	
	# Long wait
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(72)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(76)
	engine.c_spawn_hoop(current_tick, [false, false, false, false])
	await rest_until_b(79)
	engine.c_spawn_hoop(current_tick, [false, true, true, true])
	await rest_until_b(84)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(88)
	engine.c_spawn_hoop(current_tick)
	await rest_until_b(92)
	engine.c_spawn_hoop(current_tick, [false, false, false, false])
	await rest_until_b(95)
	
	# ...
	engine.c_spawn_hoop(current_tick, [true, true, false, false])
	await rest_until_b(97)
	engine.c_spawn_hoop(current_tick, [false, false, false, false])
	await rest_until_b(101)
	engine.c_spawn_hoop(current_tick)
	
	# There was stuff in between here but i dont remember
	await rest_until_b(108)
	
	engine.c_spawn_hoop(current_tick)
	
	await rest_until_b(115)

extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_donkdonk/donkdonk.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlDonkDonk
	engine.next_step = current_tick
	engine.rhythm = -1
	
	engine.c_switch(current_tick)
	await rest_b(4)
	
	engine.c_switch(current_tick)
	
	await rest_b(4)
	
	engine.c_switch(current_tick)
	
	await rest_b(4)
	
	engine.c_switch(current_tick)
	await rest_b(2)
	engine.c_switch(current_tick)
	await rest_b(2)
	engine.c_switch(current_tick)
	await rest_b(2)
	engine.c_switch(current_tick)
	
	await rest_b(8)
	engine.c_switch(current_tick)
	await rest_b(8)
	engine.c_switch(current_tick)
	await rest_b(4)
	engine.c_switch(current_tick)
	
	await rest_b(8)
	engine.stop_step = current_tick + 96

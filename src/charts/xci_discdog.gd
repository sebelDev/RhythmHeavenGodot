extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/xci_discdog/xci_discdog.tscn"


func run(engine: GameEngine = null) -> void:
	
	await rest_b(2)
	
	#region First part
	engine.c_throw_disc(current_tick)
	await rest_b(8)
	engine.c_throw_disc(current_tick)
	await rest_b(16)
	engine.c_throw_disc(current_tick)
	await rest_b(16)
	engine.c_throw_disc(current_tick)
	await rest_b(12)
	
	engine.c_throw_disc(current_tick)
	await rest_b(8)
	engine.c_throw_disc(current_tick)
	print('Alright?')
	await rest_b(12)
	engine.c_throw_disc(current_tick, true)
	await rest_b(16)
	#endregion
	
	#region Second part
	engine.c_throw_disc(current_tick)
	await rest_b(16)
	engine.c_throw_disc(current_tick)
	await rest_b(12)
	
	engine.c_throw_disc(current_tick)
	await rest_b(8)
	print('Silent throw comes next. Get ready.')
	engine.c_throw_disc(current_tick)
	await rest_b(12)
	print("FIRST SILENT THROW. HERE WE GO.")
	engine.c_throw_disc(current_tick, true)
	await rest_b(8)
	#endregion
	
	#region Part after the first dramatic throw
	engine.c_throw_disc(current_tick)
	await rest_b(8)
	engine.c_throw_disc(current_tick)
	await rest_b(10)
	engine.c_throw_disc(current_tick)
	print("E?")
	await rest_b(10)
	engine.c_throw_disc(current_tick)
	print("Loop.")
	
	# Second dramatic throw
	await rest_b(12)
	engine.c_throw_disc(current_tick)
	
	await rest_b(12)
	engine.c_throw_disc(current_tick)
	print('1')
	await rest_b(8)
	engine.c_throw_disc(current_tick)
	await rest_b(12)
	engine.c_throw_disc(current_tick)
	await rest_b(8)
	engine.c_throw_disc(current_tick)
	#endregion
	
	print('Chart end.')

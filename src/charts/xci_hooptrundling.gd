extends Chart

func load_first_engine() -> GameEngine:
	
	var engine = preloads.instantiate()
	return engine


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn")


func run() -> void:
	
	var engine = load_first_engine() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	print("Here we go! Hoop Trundling!")
	await rest_b(20)
	
	print("Pa pi pu pe po!")
	
	#region Nintendo direct part
	print("Nintendo Direct")
	engine.spawn_hoop(current_tick)
	await rest_b(8)
	engine.spawn_hoop(current_tick)
	await rest_b(8)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(7)
	engine.spawn_hoop(current_tick)
	#endregion
	
	await rest_b(5)
	
	#region Remix 20 part
	print("Remix 20")
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(7)
	engine.spawn_hoop(current_tick)
	await rest_b(5)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(7)
	
	print('Line break')
	engine.spawn_hoop(current_tick)
	await rest_b(5)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	#endregion
	
	#region Rhythm change
	
	await rest_b(2)
	print("RHYTHM CHANGE 2")
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	await rest(24)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	
	print('Dundundu ndund ujaq')
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	await rest(24)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	await rest(24)
	
	print("na na nana an a")
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	await rest(24)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	await rest(24)
	
	print('EEE	')
	engine.spawn_hoop(current_tick)
	#endregion
	
	print('Rhythm change over!')
	await rest_b(3)
	await rest(24)
	print("FYI this is where i'd put the skill star")
	engine.spawn_hoop(current_tick)
	
	print("Chart ended")

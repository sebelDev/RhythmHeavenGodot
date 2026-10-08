extends Chart

func get_first_engine() -> GameEngine:
	
	var engine = preloads.instantiate()
	return engine


func setup() -> void:
	
	preloads = load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn")


func run() -> void:
	
	var engine = get_first_engine() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	root.input_tracker.current_criteria = "basic"
	
	print("Here we go! Hoop Trundling!")
	await rest_b(20)
	
	print("Pa pi pu pe po!")
	
	#region Nintendo direct part
	print("Nintendo Direct")
	engine.c_spawn_hoop(current_tick)
	await rest_b(8)
	engine.c_spawn_hoop(current_tick)
	await rest_b(8)
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	await rest_b(7)
	engine.c_spawn_hoop(current_tick)
	#endregion
	
	await rest_b(5)
	
	#region Remix 20 part
	print("Remix 20")
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	await rest_b(7)
	engine.c_spawn_hoop(current_tick)
	await rest_b(5)
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	await rest_b(7)
	
	print('Line break')
	engine.c_spawn_hoop(current_tick)
	await rest_b(5)
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	#endregion
	
	#region Rhythm change
	
	root.input_tracker.current_criteria = "change"
	
	await rest_b(3)
	print('Rhythm change')
	engine.c_spawn_hoop(current_tick)
	await rest_b(3)
	await rest(24)
	engine.c_spawn_hoop(current_tick)
	await rest_b(2)
	await rest(24)
	engine.c_spawn_hoop(current_tick)
	
	# Main part of rhythm change
	await rest_b(3)
	await rest(24)
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	
	# Onbeat part
	await rest_b(4)
	await rest(24)
	print('Onbeat hoop! Uh oh!')
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	
	await rest_b(3)
	await rest(24)
	print('Offbeat again!')
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	
	await rest_b(4)
	await rest(24)
	print('Onbeat hoop again!')
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	
	#endregion
	
	# Rhythm change repeat
	await rest_b(3)
	await rest(24)
	print("Rhythm change repeat")
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	
	# Onbeat part
	await rest_b(4)
	await rest(24)
	print('Onbeat hoop! Uh oh!')
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	await rest_b(7)
	
	#region Skill star
	root.input_tracker.current_criteria = "hide"
	print('This is where the skill star would be in my opinion')
	engine.c_spawn_hoop(current_tick)
	#endregion
	
	await rest_b(8)
	
	root.input_tracker.current_criteria = "basic"
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	engine.c_spawn_hoop(current_tick)
	await rest_b(5)
	engine.c_spawn_hoop(current_tick)
	await rest_b(7)
	
	print('line break')
	engine.c_spawn_hoop(current_tick)
	await rest_b(9)
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)

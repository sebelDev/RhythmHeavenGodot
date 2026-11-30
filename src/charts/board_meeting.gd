extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_boardmeeting/board_meeting_type_00.tscn"


func run(engine: GameEngine = null) -> void:
	
	root.metronome.swing = 32
	engine = engine as RvlBoardMeeting
	
	await rest_b(14)
	engine.c_prepare()
	await rest_b(1)
	engine.c_all_spin()
	await rest_b(1)
	engine.c_all_stop_onbeat(current_tick)
	
	await rest_until_b(21)
	engine.c_prepare()
	await rest_b(1)
	
	for i in 4:
		engine.c_start_spin(current_tick)
		await rest_b(4)
		engine.c_stop(current_tick)
		
		if i == 3:
			await rest_b(3)
		else:
			await rest_b(4)
	
	engine.c_prepare()
	await rest_b(1)
	engine.c_all_spin()
	await rest_b(1)
	engine.c_stop(current_tick, 96)
	
	await rest_until_b(64)
	engine.c_prepare()
	await rest_b(1)
	engine.c_all_spin()
	await rest_b(1)
	engine.c_stop(current_tick)
	
	await rest_until_b(72)
	engine.c_prepare()
	await rest_b(1)
	engine.c_all_spin()
	await rest_until_b(76)
	engine.c_all_stop_onbeat(current_tick)
	
	await rest_until_b(82)
	engine.c_prepare()
	await rest_b(1)
	engine.c_all_spin()
	await rest_b(1)
	engine.c_all_stop_onbeat(current_tick)
	
	await rest_until_b(89)
	engine.c_prepare()
	await rest_b(1)
	
	engine.c_start_spin(current_tick)
	await rest_b(4)
	engine.c_stop(current_tick)
	await rest_b(4)
	
	engine.c_start_spin(current_tick)
	await rest_b(3)
	engine.c_stop(current_tick)
	await rest_b(5)
	
	print("Repeat")
	engine.c_start_spin(current_tick)
	await rest_b(4)
	engine.c_stop(current_tick)
	await rest_b(4)
	
	engine.c_start_spin(current_tick)
	await rest_b(3)
	engine.c_stop(current_tick)
	await rest_b(5)
	
	engine.c_start_spin(current_tick)
	await rest_b(4)
	engine.c_stop(current_tick)
	await rest_b(4)
	
	await rest_until_b(130)
	engine.c_prepare()
	await rest_b(2)
	engine.c_all_spin()
	await rest_b(1)
	engine.c_all_stop_offbeat(current_tick)

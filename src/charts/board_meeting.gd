extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_boardmeeting/board_meeting_type_00.tscn"


func run(engine: GameEngine = null) -> void:
	
	root.metronome.swing = 32
	engine = engine as RvlBoardMeeting
	
	await rest_b(1)
	engine.c_prepare()
	await rest_b(1)
	engine.c_start_spin(current_tick)
	await rest_b(4)
	engine.c_stop(current_tick)
	
	await rest_b(4)
	engine.c_prepare()
	await rest_b(1)
	engine.c_all_spin()
	await rest_b(1)
	engine.c_all_stop_onbeat(current_tick)

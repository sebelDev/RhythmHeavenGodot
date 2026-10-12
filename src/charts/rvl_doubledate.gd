extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/rvl_doubledate/double_date.tscn"


func run(engine: GameEngine = null) -> void:
	
	print("Go!")
	
	await rest_b(1)
	engine.c_soccerball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(1)
	engine.c_basketball(current_tick)
	await rest_b(1)
	engine.c_football(current_tick)
	await rest_b(2)
	engine.c_football(current_tick)
	await rest(72)
	engine.c_football(current_tick)
	await rest(72)
	engine.c_football(current_tick)
	await rest_b(2)
	engine.c_football(current_tick)
	engine.c_basketball(current_tick)
	await rest(72)
	engine.c_basketball(current_tick)
	await rest(72)
	engine.c_basketball(current_tick)
	await rest(72)
	engine.c_football(current_tick)
	engine.c_soccerball(current_tick)
	
	if true:
		return
	
	#region Intro
	await rest_b(1)
	engine.c_soccerball(current_tick)
	await rest_b(2)
	engine.c_soccerball(current_tick)
	await rest_b(2)
	engine.c_soccerball(current_tick)
	await rest_b(2)
	engine.c_basketball(current_tick)
	await rest_b(2)
	engine.c_soccerball(current_tick)
	await rest_b(2)
	engine.c_soccerball(current_tick)
	await rest_b(2)
	engine.c_football(current_tick)
	#endregion
	
	await rest_b(6)
	
	engine.c_soccerball(current_tick)
	await rest_b(4)
	engine.c_soccerball(current_tick)
	await rest_b(4)
	engine.c_soccerball(current_tick)
	await rest_b(4)
	engine.c_basketball(current_tick)
	await rest_b(4)
	engine.c_soccerball(current_tick)
	await rest_b(4)
	engine.c_soccerball(current_tick)
	await rest_b(4)
	engine.c_soccerball(current_tick)
	await rest_b(4)

extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/ntr_fillbots/ntr_fillbots.tscn"


func run(engine: GameEngine = null) -> void:
	
	await rest_b(9)
	
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_b(4)
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_b(4)
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_b(4)
	await rest_until(engine.c_spawn_robot(current_tick))
	await rest_until(engine.c_spawn_big_robot(current_tick))

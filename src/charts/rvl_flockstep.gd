extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_flockstep/flockstep.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlFlockStep
	
	engine.c_jump(current_tick)
	engine.all_birds_beat()
	await rest_b(1)
	engine.all_birds_beat()
	await rest_b(1)
	
	engine.c_jump(current_tick)
	await rest_b(5)
	engine.all_birds_beat()
	await rest_b(3)
	await rest(24)
	engine.c_jump(current_tick)
	await rest_b(7)
	await rest(24)
	
	engine.next_step = current_tick + 144
	root.countin_1.play()
	engine.all_birds_beat()
	await rest_b(1)
	
	root.countin_2.play()
	engine.all_birds_beat()
	await rest_b(1)
	
	root.countin_3.play()
	engine.all_birds_beat()
	await rest_b(1)
	
	root.countin_4.play()
	engine.all_birds_lift_leg()
	await rest_b(1)
	
	await rest_b(4)
	engine.c_jump(current_tick)
	
	await rest_b(4)
	engine.c_jump(current_tick)
	await rest_b(2)
	engine.c_jump(current_tick)
	await rest_b(2)

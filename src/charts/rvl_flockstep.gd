extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_flockstep/flockstep.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlFlockStep
	
	await rest_b(2)
	
	engine.c_jump(current_tick)
	await rest_b(8)
	engine.c_jump(current_tick)
	await rest_b(8)
	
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

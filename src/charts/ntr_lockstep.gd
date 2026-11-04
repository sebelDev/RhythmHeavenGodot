extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/ntr_lockstep/lockstep.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as NtrLockstep
	
	await rest_b(2)
	
	root.cowbell.play(); await rest_b(2)
	root.cowbell.play(); await rest_b(2)
	
	root.cowbell.play(); await rest_b(1)
	root.cowbell.play(); await rest_b(1)
	
	engine.c_switch_to_onbeat(current_tick)
	root.cowbell.play(); await rest_b(1)
	root.cowbell.play(); await rest_b(1)
	
	await rest_b(8)
	engine.c_switch_to_offbeat(current_tick)
	await rest_b(8)
	engine.c_switch_to_onbeat(current_tick)
	
	await rest_b(4)
	engine.c_switch_to_offbeat(current_tick, 2)
	await rest_b(6)
	engine.c_switch_to_onbeat(current_tick)

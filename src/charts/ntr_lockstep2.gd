extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/ntr_lockstep/lockstep.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as NtrLockstep
	root.metronome.swing = 32
	
	await rest_b(10)
	
	root.cowbell.play(); await rest_b(2)
	root.cowbell.play(); await rest_b(2)
	
	engine.next_step = current_tick + 144
	engine.rhythm = 0
	
	root.cowbell.play(); await rest_b(1)
	root.cowbell.play(); await rest_b(1)
	root.cowbell.play(); await rest_b(1)
	root.cowbell.play(); await rest_b(1)
	await rest_until_b(30)
	
	# Start
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(48)
	engine.c_switch_to_onbeat(current_tick)
	await rest_until_b(62)
	
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(80)
	engine.c_switch_to_onbeat(current_tick)
	await rest_until_b(86)
	
	# Final remix part
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(96)
	engine.c_switch_to_onbeat(current_tick)
	await rest_until_b(102)
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(112)
	engine.c_switch_to_onbeat(current_tick)
	await rest_b(2)
	
	# Quick part
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(120)
	engine.c_switch_to_onbeat(current_tick)
	await rest_b(2)
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(128)
	engine.c_switch_to_onbeat(current_tick)
	await rest_b(2)
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(140)
	engine.c_switch_to_onbeat(current_tick)
	await rest_until_b(150)
	
	# Intense part
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(158)
	engine.c_switch_to_onbeat(current_tick)
	await rest_until_b(166)
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(174)
	engine.c_switch_to_onbeat(current_tick)
	
	# Remix 10 (DS) part
	await rest_until_b(190)
	engine.c_switch_to_offbeat(current_tick)
	await rest_until_b(208)
	engine.c_switch_to_onbeat(current_tick)

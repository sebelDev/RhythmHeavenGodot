extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	
	first_engine = "res://src/scenes/engines/rvl_taptroupe/tap_troupe.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlTapTroupe
	
	root.countin_3.play()
	engine.tappers_beat()
	await rest_b(1)
	
	engine.next_step = current_tick
	root.countin_4.play()
	engine.tappers_beat()
	await rest_b(1)
	
	await rest_b(2)
	engine.c_switch_rhythm(current_tick, 3)
	
	await rest_b(8)
	engine.c_switch_rhythm(current_tick, 5)
	
	await rest_b(12)
	engine.c_switch_rhythm(current_tick, 7)
	
	await rest_b(12)
	engine.c_switch_rhythm(current_tick, 17)

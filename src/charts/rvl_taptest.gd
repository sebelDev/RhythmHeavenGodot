extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	
	first_engine = "res://src/scenes/engines/rvl_taptroupe/tap_troupe.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlTapTroupe
	
	engine.next_step = 96
	
	for i in 2:
		engine.other_tappers_play_animation(3, root.metronome.get_spb())
		engine.get_node("Visuals/Tapper3").play_animation(3, root.metronome.get_spb())
		await rest_b(1)
	
	await rest_b(2)
	engine.switch_rhythm(current_tick, 3)
	
	await rest_b(8)
	engine.switch_rhythm(current_tick, 6)
	
	await rest_b(12)
	engine.switch_rhythm(current_tick, 12)
	
	await rest_b(12)
	engine.switch_rhythm(current_tick, 18)

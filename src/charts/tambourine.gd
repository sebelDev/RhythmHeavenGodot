extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_tambourine/tambourine_type_00.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlTambourine
	
	root.cowbell.play()
	await rest_b(1)
	
	await rest_until(engine.c_pattern(current_tick, "aaaaabb", 48))
	await rest_b(1)
	await rest_until(engine.c_pattern(current_tick, "a a a a bb b", 24))

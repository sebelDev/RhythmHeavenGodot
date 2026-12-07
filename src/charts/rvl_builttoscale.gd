extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_builttoscale/built_to_scale_type_00.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlBuiltToScale
	
	engine.c_spawn_rod(current_tick)

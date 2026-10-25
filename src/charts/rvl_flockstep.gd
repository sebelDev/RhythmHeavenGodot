extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_flockstep/flockstep.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlFlockStep
	engine.next_step = 48

extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_donkdonk/donkdonk.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlDonkDonk
	engine.next_step = current_tick
	engine.rhythm = 0

extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_germaerobics/germ_aerobics.tscn"


func run(engine: GameEngine = null) -> void:
	
	await rest_b(2)
	engine = engine as XciGermAerobics
	engine.start_aerobics(current_tick)

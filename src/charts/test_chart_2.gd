extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_fruitflex/fruit_flex.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciFruitFlex
	
	await rest_b(2)
	
	engine.c_apple(current_tick)
	
	await rest_b(4)
	
	engine.c_apple(current_tick, true)
	await rest_b(2)
	engine.c_apple(current_tick, true)
	await rest_b(2)
	engine.c_apple(current_tick, true)
	await rest_b(2)
	engine.c_lemon(current_tick)
	await rest_b(2)
	engine.c_lemon(current_tick)
	await rest_b(2)
	engine.c_apple(current_tick, true)
	await rest_b(2)
	engine.c_apple(current_tick, true)

extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine.c_spawn_hoop(current_tick, [true, true, false, false])
	await rest_b(2)
	engine.c_spawn_hoop(current_tick, [true, true, false, false])
	await rest_b(2)
	engine.c_spawn_hoop(current_tick, [true, true, false, false])
	await rest_b(2)

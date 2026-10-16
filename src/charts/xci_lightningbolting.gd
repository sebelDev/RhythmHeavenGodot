extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/xci_lightningbolting/lightningbolting.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciLightningBolting
	root.metronome.swing = 32
	
	await rest_b(8)
	
	print("It's time to lightning bolt!")
	
	engine.c_yellow_cloud(current_tick, 5)
	
	await rest_b(8)
	
	engine.c_purple_cloud(current_tick, 5)

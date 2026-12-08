extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	first_engine = "res://src/scenes/engines/xci_lightningbolting/lightningbolting.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciLightningBolting
	root.metronome.swing = 32
	
	engine.c_yellow_cloud(current_tick - 48)
	await rest_b(4)
	
	#region Overlapping cues
	print("WATCH OUT THERE'S 30 LIGHTNING STRIKES")
	engine.c_purple_cloud(current_tick, 15)
	engine.c_yellow_cloud(current_tick, 15)
	await rest_b(31)
	#endregion
	
	await rest_b(6)
	
	#region Normal section
	print("Okay!")
	engine.c_yellow_cloud(current_tick)
	await rest_b(4)
	
	engine.c_purple_cloud(current_tick)
	await rest_b(4)
	engine.c_purple_cloud(current_tick)
	await rest_b(8)
	
	engine.c_yellow_cloud(current_tick)
	await rest_b(4)
	
	engine.c_purple_cloud(current_tick)
	await rest_b(4)
	engine.c_purple_cloud(current_tick)
	await rest_b(4)
	#endregion
	
	engine.c_purple_cloud(current_tick, 4)
	await rest_b(4)
	
	#region Offbeat evil section
	await rest(72)
	print('GET TROLLED')
	
	engine.c_yellow_cloud(current_tick, 3)
	
	await rest_b(8)
	
	engine.c_purple_cloud(current_tick, 2)
	await rest_b(4)
	engine.c_purple_cloud(current_tick, 2)
	await rest_b(3)
	await rest(24)
	root.input_tracker.set_skill_star(current_tick, 96+(root.metronome.swing-24))
	engine.c_yellow_cloud(current_tick)
	await rest_b(1)
	engine.c_purple_cloud(current_tick)
	
	await rest_b(4)
	engine.c_purple_cloud(current_tick, 3)

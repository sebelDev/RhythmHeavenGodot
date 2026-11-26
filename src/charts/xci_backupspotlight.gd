extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_backupspotlight/backup_spotlight.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciBackupSpotlight
	
	# Start
	await rest_until_b(18)
	engine.c_start_posing(current_tick)
	await rest_until_b(31)
	engine.c_countout(current_tick)
	await rest_until_b(42)
	
	engine.c_start_posing(current_tick)
	await rest_until_b(71)
	engine.c_countout(current_tick)
	await rest_until_b(82)
	
	engine.c_start_posing(current_tick)
	await rest_until_b(99)
	engine.c_countout(current_tick)
	await rest_b(7)
	
	# Long dance
	engine.c_start_dance(current_tick)
	await rest_until_b(151)
	engine.c_countout(current_tick)
	await rest_until_b(162)
	
	# Quiet part
	engine.c_start_posing(current_tick)
	await rest_until_b(183)
	engine.c_countout(current_tick)
	
	await rest_until_b(190)
	engine.c_start_posing(current_tick)
	await rest_b(1)
	engine.c_countout(current_tick)
	
	# Best part!
	await rest_until_b(202)
	engine.c_start_dance(current_tick)
	await rest_until_b(239)
	engine.c_countout(current_tick)
	
	await rest_until_b(254)
	engine.c_start_posing(current_tick)
	await rest_b(1)
	engine.c_countout(current_tick)

extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_backupspotlight/backup_spotlight_2.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciBackupSpotlight
	
	# Woodblock countin
	root.woodblock.play()
	await rest_b(2)
	root.woodblock.play()
	await rest_b(2)
	
	root.woodblock.play()
	await rest_b(1)
	root.woodblock.play()
	await rest_b(1)
	
	root.woodblock.play()
	engine.c_start_dance(current_tick)
	await rest_b(1)
	root.woodblock.play()
	await rest_b(1)
	
	await rest_until_b(35)
	engine.c_countout(current_tick)
	await rest_until_b(46)
	
	# Beginning elbowing
	engine.c_start_posing(current_tick)
	await rest_until_b(51)
	engine.c_countout(current_tick)
	await rest_until_b(62)
	
	engine.c_start_posing(current_tick)
	await rest_until_b(71)
	engine.c_countout(current_tick)
	await rest_until_b(80)
	
	# Flashy moves
	engine.c_flashy_move(current_tick)
	await rest_until_b(88)
	engine.c_flashy_move(current_tick)
	await rest_until_b(96)
	engine.c_flashy_move(current_tick)
	await rest_until_b(106)
	
	# Beat drop
	engine.c_start_dance(current_tick)
	await rest_until_b(112)
	engine.c_flashy_move(current_tick)
	await rest_until_b(120)
	engine.c_flashy_move(current_tick)
	await rest_until_b(128)
	engine.c_flashy_move(current_tick)
	await rest_until_b(136)
	
	engine.c_flashy_move(current_tick)
	await rest_until_b(140)
	engine.c_flashy_move(current_tick)
	await rest_until_b(144)
	engine.c_flashy_move(current_tick)
	await rest_until_b(160)
	
	# End
	engine.c_flashy_move(current_tick)
	await rest_until_b(175)
	engine.c_countout(current_tick)
	
	print("end")

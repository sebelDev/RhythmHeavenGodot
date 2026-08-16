extends Chart

func initialise_game() -> void:
	
	bpm = 111


func run() -> void:
	
	var viewport = root.create_viewport(root.SCREEN_SIZES[GameEngine.GameConsole.SWITCH])
	var discdog: XciDiscDog = root.load_engine("res://src/scenes/engines/xci_discdog/xci_discdog.tscn")
	viewport.add_child(discdog)
	
	await rest(96)
	await rest(96)
	await rest(96)
	discdog.whistle_cue(current_tick)
	
	await rest(48)
	await rest(48)
	await rest(48 * 8)
	
	await rest(96)
	discdog.whistle_cue(current_tick)
	
	await rest(48)
	await rest(48)
	await rest(48 * 8)

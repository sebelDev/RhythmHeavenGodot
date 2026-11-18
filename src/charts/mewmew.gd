extends Chart

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/xci_backupspotlight/backup_spotlight.tscn"



func setup():
	
	preloads = {
		"backupspotlight": load("res://src/scenes/engines/xci_backupspotlight/backup_spotlight.tscn"),
		"ribbitrocket": load("res://src/scenes/engines/xci_ribbitrocket/ribbit_rocket.tscn"),
		"lightningbolting": load("res://src/scenes/engines/xci_lightningbolting/lightningbolting.tscn"),
		"discdog": load("res://src/scenes/engines/xci_discdog/xci_discdog.tscn"),
		"lockstep": load("res://src/scenes/engines/ntr_lockstep/lockstep.tscn"),
		"hooptrundling": load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn"),
		"fillbots": load("res://src/scenes/engines/ntr_fillbots/ntr_fillbots.tscn"),
		"taptroupe": load("res://src/scenes/engines/rvl_taptroupe/tap_troupe.tscn"),
		"flockstep": load("res://src/scenes/engines/rvl_flockstep/flockstep.tscn"),
		"tambourine": load("res://src/scenes/engines/rvl_tambourine/tambourine_type_00.tscn"),
		"screwbots": load("res://src/scenes/engines/rvl_screwbotfactory/screwbot_factory_type_00.tscn"),
		"germaerobics": load("res://src/scenes/engines/xci_germaerobics/germ_aerobics.tscn"),
		"doubledate": load("res://src/scenes/engines/rvl_doubledate/double_date.tscn"),
		"fruitflex": load("res://src/scenes/engines/xci_fruitflex/fruit_flex.tscn")
	}


func run(engine: GameEngine = null) -> void:
	
	engine = engine as XciBackupSpotlight
	
	root.woodblock.play()
	await rest_b(2)
	root.woodblock.play()
	await rest_b(2)
	
	root.woodblock.play()
	await rest_b(1)
	root.woodblock.play()
	await rest_b(1)
	root.woodblock.play()
	engine.c_start_posing(current_tick)
	await rest_b(1)
	root.woodblock.play()
	await rest_b(1)
	
	await rest_b(8)
	engine.c_start_dance(current_tick)
	await rest_b(19)
	engine.c_countout(current_tick)
	await rest_b(5)
	
	engine.queue_free()
	engine = preloads.get("ribbitrocket").instantiate()
	engine = engine as XciRibbitRocket
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(4)
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(4)
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(2)
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(2)
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(4)
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(4)
	engine.c_spawn_tadpole(current_tick, 1)
	await rest_b(4)
	engine.c_spawn_frog(current_tick, 2)
	await rest_b(2)
	engine.c_spawn_frog(current_tick, 1)
	await rest_b(1)
	engine.c_spawn_tadpole(current_tick, 1)
	await rest_b(5)
	
	engine.queue_free()
	engine = preloads.get("lightningbolting").instantiate()
	engine = engine as XciLightningBolting
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	
	engine.c_yellow_cloud(current_tick)
	await rest_b(4)
	engine.c_yellow_cloud(current_tick)
	await rest_b(3)
	engine.c_yellow_cloud(current_tick, 3)
	await rest_b(8)
	engine.c_yellow_cloud(current_tick)
	await rest_b(4)
	engine.c_yellow_cloud(current_tick)
	await rest_b(3)
	engine.c_yellow_cloud(current_tick, 4)
	await rest_b(10)
	
	engine.queue_free()
	engine = preloads.get("discdog").instantiate()
	engine = engine as XciDiscDog
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	
	await rest_b(2)
	engine.c_throw_disc(current_tick)
	await rest_b(10)
	engine.c_throw_disc(current_tick)
	await rest_b(10)
	engine.c_throw_disc(current_tick)
	await rest_b(8)
	
	engine.visible = false
	engine.controller.enabled = false
	
	var alt_engine: NtrLockstep = preloads.get("lockstep").instantiate()
	alt_engine.root = root
	root.main_viewport_container.resize_to_engine(alt_engine)
	root.main_viewport_container.viewport.add_child(alt_engine)
	alt_engine.c_switch_to_onbeat(current_tick)
	await rest_b(14)
	alt_engine.c_switch_to_offbeat(current_tick)
	await rest_b(16)
	alt_engine.c_switch_to_onbeat(current_tick)
	await rest_b(4)
	
	alt_engine.queue_free()
	
	engine = preloads.get("hooptrundling").instantiate()
	engine = engine as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	engine.controller.enabled = false
	
	await rest_b(3)
	engine.controller.enabled = true
	engine.c_spawn_hoop(current_tick, [false, true, false, true])
	await rest_b(4)
	engine.c_spawn_hoop(current_tick, [false, false, false, false])
	await rest_b(4)
	engine.c_spawn_hoop(current_tick, [true, true, false, false])
	await rest_b(2)
	engine.c_spawn_hoop(current_tick)
	await rest_b(2)
	engine.c_spawn_hoop(current_tick)
	await rest_b(2)
	engine.c_spawn_hoop(current_tick)
	await rest_b(2)
	engine.c_spawn_hoop(current_tick)
	await rest_b(4)
	
	engine.queue_free()
	engine = preloads.get("fillbots").instantiate()
	engine = engine as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.c_spawn_big_robot(current_tick)
	await rest_b(12)
	engine.c_spawn_big_robot(current_tick)
	await rest_b(12)
	root.input_tracker.set_skill_star(current_tick, 48*8)
	engine.c_spawn_robot(current_tick)
	
	await rest_b(10)
	root.countin_2.play()
	await rest_b(1)
	
	engine.queue_free()
	engine = preloads.get("taptroupe").instantiate()
	engine = engine as RvlTapTroupe
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	root.countin_3.play()
	await rest_b(1)
	root.countin_4.play()
	engine.next_step = current_tick
	await rest_b(12)
	
	engine.c_switch_rhythm(current_tick, 13)
	
	await rest_b(12)
	
	engine.c_switch_rhythm(current_tick, 3)
	
	await rest_b(12)
	
	engine.c_switch_rhythm(current_tick, 8)
	
	await rest_b(8)
	await rest(24)
	
	engine.queue_free()
	engine = preloads.get("flockstep").instantiate()
	engine = engine as RvlFlockStep
	engine.root = root
	engine.next_step = current_tick - 24
	root.main_viewport_container.viewport.add_child(engine)
	engine.all_birds_lift_leg()
	
	await rest(24)
	
	await rest_b(4)
	
	engine.c_jump(current_tick)
	await rest_b(4)
	engine.c_jump(current_tick)
	await rest_b(4)
	engine.c_jump(current_tick)
	await rest_b(8)
	engine.c_jump(current_tick)
	await rest_b(8)
	engine.c_jump(current_tick)
	engine.next_step = -1
	await rest_b(3)
	await rest(36)
	engine.controller.enabled = false
	await rest(12)
	
	engine.queue_free()
	engine = preloads.get("discdog").instantiate()
	engine = engine as XciDiscDog
	engine.root = root
	root.main_viewport_container.resize_to_engine(engine)
	root.main_viewport_container.viewport.add_child(engine)
	
	await rest_b(2)
	engine.c_throw_disc(current_tick)
	await rest_b(10)
	engine.c_throw_disc(current_tick)
	await rest_b(10)
	engine.c_throw_disc(current_tick)
	await rest_b(10)
	
	engine.queue_free()
	engine = preloads.get("tambourine").instantiate()
	engine = engine as RvlTambourine
	engine.root = root
	root.main_viewport_container.resize_to_engine(engine)
	root.main_viewport_container.viewport.add_child(engine)
	
	await rest_until(engine.c_pattern(current_tick, "a     a a a a a b  bb  bbbb   ", 24))
	await rest_b(1)
	await rest_until(engine.c_pattern(current_tick, "a     a a a a a b  bb  bbbb   ", 24))
	await rest_b(1)
	await rest_until(engine.c_pattern(current_tick, "aaaabbb", 48))
	
	await rest_b(3)
	
	engine.queue_free()
	engine = preloads.get("lockstep").instantiate() as NtrLockstep
	engine.root = root
	root.main_viewport_container.resize_to_engine(engine)
	root.main_viewport_container.viewport.add_child(engine)
	engine.c_switch_to_onbeat(current_tick)
	await rest_b(14)
	engine.c_switch_to_offbeat(current_tick)
	await rest_b(16)
	engine.c_switch_to_onbeat(current_tick)
	await rest_b(4)
	
	engine.queue_free()
	engine = preloads.get("screwbots").instantiate() as RvlScrewbotFactory
	engine.root = root
	root.main_viewport_container.resize_to_engine(engine)
	root.main_viewport_container.viewport.add_child(engine)
	
	engine.controller.enabled = false
	engine.c_crane_lower()
	
	await rest_b(2)
	engine.c_crane_grab_grey(current_tick)
	await rest_b(1)
	engine.controller.enabled = true
	engine.c_crane_place(current_tick)
	
	await rest_b(2)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_grey(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	await rest_b(2)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_grey(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	await rest_b(2)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_white(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	await rest_b(1)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_white(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	await rest_b(1)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_white(current_tick)
	await rest_b(1)
	engine.c_crane_place(current_tick)
	
	for i in 6:
		await rest(24)
		engine.c_crane_lower()
		await rest(24)
		engine.c_crane_grab_white(current_tick)
		await rest_b(1)
		engine.c_crane_place(current_tick)
		await rest(24)
		engine.c_crane_lower()
		await rest(24)
		engine.c_crane_grab_white(current_tick)
		await rest_b(1)
		engine.c_crane_place(current_tick)
	
	await rest_b(1)
	engine.c_crane_lower()
	await rest_b(1)
	engine.c_crane_grab_grey(current_tick)
	await rest_b(2)
	engine.c_crane_place(current_tick)
	
	await rest_b(4)
	
	engine.queue_free()
	engine = preloads.get("germaerobics").instantiate() as XciGermAerobics
	engine.root = root
	root.main_viewport_container.resize_to_engine(engine)
	root.main_viewport_container.viewport.add_child(engine)
	
	await rest_b(3)
	engine.c_start_slow_aerobics(current_tick)
	
	await rest_b(8)
	engine.c_fast(current_tick)
	await rest_b(4)
	engine.c_fast(current_tick)
	await rest_b(4)
	engine.c_fast(current_tick)
	await rest_b(6)
	engine.c_stop_aerobics(current_tick)
	
	await rest_b(4)
	
	engine.queue_free()
	engine = preloads.get("fruitflex").instantiate() as XciFruitFlex
	engine.root = root
	root.main_viewport_container.resize_to_engine(engine)
	root.main_viewport_container.viewport.add_child(engine)
	
	engine.c_lemon(current_tick)
	
	await rest_b(4)
	
	engine.c_lemon(current_tick)
	
	await rest_b(4)
	
	engine.queue_free()
	engine = preloads.get("doubledate").instantiate() as RvlDoubleDate
	engine.root = root
	root.main_viewport_container.resize_to_engine(engine)
	root.main_viewport_container.viewport.add_child(engine)
	
	engine.c_basketball(current_tick, 96)
	await rest_b(3)
	engine.c_basketball(current_tick, 96)
	
	await rest_b(3)
	engine.c_football(current_tick, 72)
	await rest_b(6)
	engine.c_football(current_tick, 72)
	
	print("Chart ended")

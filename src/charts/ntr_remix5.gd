extends Chart


func setup() -> void:
	
	preloads = {
		"fillbots": load("res://src/scenes/engines/ntr_fillbots/ntr_fillbots.tscn"),
		"discdog": load("res://src/scenes/engines/xci_discdog/xci_discdog.tscn"),
		"hooptrundling": load("res://src/scenes/engines/xci_hooptrundling/xci_hooptrundling.tscn"),
	}


func load_first_engine() -> GameEngine:
	
	return preloads.get("hooptrundling").instantiate()


func run() -> void:
	
	var engine = load_first_engine() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	#region start
	await rest_b(5)
	
	engine.spawn_hoop(current_tick)
	
	await rest_b(3)
	
	engine.spawn_hoop(current_tick)
	
	await rest(72)
	engine.spawn_hoop(current_tick)
	await rest(72)
	engine.bubbles = [true, true, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	
	await rest_b(1)
	
	# Change to fillbots
	engine.queue_free()
	engine = preloads["fillbots"].instantiate() as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.spawn_robot(current_tick, 4)
	
	await rest_b(10)
	
	# Change to hoop trundling
	engine.queue_free()
	engine = preloads["hooptrundling"].instantiate() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	await rest_b(1)
	engine.bubbles = [true, true, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(6)
	
	# Change to disc dog
	engine.queue_free()
	engine = preloads["discdog"].instantiate() as XciDiscDog
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.countdown(current_tick)
	await rest_until(
		engine.throw_disc(current_tick)
	)
	
	await rest_b(3)
	#endregion
	
	# Change to hoop trundling
	engine.queue_free()
	engine = preloads["hooptrundling"].instantiate() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	await rest_b(1)
	engine.bubbles = [true, true, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(2)
	engine.bubbles = [false, false, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(5)
	
	# Change to fillbots
	engine.queue_free()
	engine = preloads["fillbots"].instantiate() as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.spawn_robot(current_tick, 4)
	
	await rest_b(10)
	
	engine.spawn_robot(current_tick, 4)
	
	await rest_b(10)
	
	#region the part that's in swing
	root.metronome.swing = 32
	
	# Change to disc dog
	engine.queue_free()
	engine = preloads["discdog"].instantiate() as XciDiscDog
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.countdown(current_tick)
	await rest_until(
		engine.throw_disc(current_tick)
	)
	
	await rest_b(2)
	
	# Change to hoop trundling
	engine.queue_free()
	engine = preloads["hooptrundling"].instantiate() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.bubbles = [false, true, false, true]
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	engine.bubbles = [false, false, false, false]
	await rest_b(5)
	engine.bubbles = [false, true, false, true]
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.spawn_hoop(current_tick)
	await rest_b(3)
	engine.bubbles = [false, false, false, false]
	engine.spawn_hoop(current_tick)
	await rest_b(5)
	
	#endregion
	
	# Change to disc dog
	engine.queue_free()
	engine = preloads["discdog"].instantiate() as XciDiscDog
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	await rest_until(
		engine.throw_disc(current_tick)
	)
	
	await rest_b(2)
	
	engine.throw_disc(current_tick)
	await rest(224)
	
	await rest_until(
		engine.throw_disc(current_tick)
	)
	
	await rest(256)
	
	root.metronome.swing = 24
	
	# Change to hoop trundling
	engine.queue_free()
	engine = preloads["hooptrundling"].instantiate() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	
	# Change to fillbots
	engine.queue_free()
	engine = preloads["fillbots"].instantiate() as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.spawn_robot(current_tick, 4)
	
	await rest_b(11)
	
	# Change to hoop trundling
	engine.queue_free()
	engine = preloads["hooptrundling"].instantiate() as XciHoopTrundling
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	engine.spawn_hoop(current_tick)
	await rest_b(4)
	
	# Change to disc dog
	print("Remix 11 moment")
	engine.can_handle_inputs = false
	engine.visible = false
	var disc_dog = preloads["discdog"].instantiate() as XciDiscDog
	disc_dog.root = root
	root.main_viewport_container.viewport.add_child(disc_dog)
	root.main_viewport_container.resize_to_engine(disc_dog)
	
	disc_dog.throw_disc(current_tick)
	await rest_b(3)
	
	disc_dog.visible = false
	disc_dog.can_handle_inputs = false
	
	engine.visible = true
	engine.can_handle_inputs = true
	
	engine.spawn_hoop(current_tick)
	
	await rest_b(3)
	
	disc_dog.visible = true
	disc_dog.can_handle_inputs = true
	engine.visible = false
	engine.can_handle_inputs = false
	
	await rest_b(4)
	
	disc_dog.visible = false
	disc_dog.can_handle_inputs = false
	
	# Change to fillbots
	engine.queue_free()
	engine = preloads["fillbots"].instantiate() as NtrFillbots
	engine.root = root
	root.main_viewport_container.viewport.add_child(engine)
	root.main_viewport_container.resize_to_engine(engine)
	
	engine.spawn_robot(current_tick, 4)
	
	await rest_b(2)
	
	disc_dog.throw_disc(current_tick, true)
	
	await rest_b(7)
	
	engine.queue_free()
	root.main_viewport_container.resize_to_engine(disc_dog)
	disc_dog.visible = true
	disc_dog.can_handle_inputs = true
	
	await rest_b(3)
	await rest_until(disc_dog.throw_disc(current_tick))
	
	disc_dog.throw_disc(current_tick)

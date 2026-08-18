extends Chart

func initialise_game():
	
	bpm = 162


func run() -> void:
	
	var viewport = root.create_viewport(root.VIEWPORT_SIZE_MEGAMIX)
	var lockstep = root.load_engine("res://src/scenes/engines/ctr_lockstep/ctr_lockstep.tscn")
	viewport.add_child(lockstep)

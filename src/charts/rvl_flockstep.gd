extends Chart

'''
cowbell
Press I for every step and ENTER for every squat/jump



IIIIII

IIIIII

IIIIII

II

II

IIIIIIIIIIIIII*long section

IIIIIIIIIIIIII

II

IIIIII

IIIIIIIIII

IIIIII

IIIIII

IIIIII

II

IIIIII

IIIIII

II

IIIIII

IIIIII

II

II



II

II

IIIIII

IIIIII

II





IIIIIIIIIIIIII

IIIIII

IIIIII

II

II

IIIIIIIIIIIIIIIII.....
'''

func _init(r_root) -> void:
	super(r_root)
	
	# Path to the engine to be loaaded goes hgere
	first_engine = "res://src/scenes/engines/rvl_flockstep/flockstep.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlFlockStep
	
	engine.all_birds_beat()
	root.cowbell.play()
	await rest_b(2)
	
	engine.all_birds_beat()
	root.cowbell.play()
	await rest_b(2)
	
	for i in 3:
		engine.all_birds_beat()
		root.cowbell.play()
		await rest_b(1)
	
	root.cowbell.play()
	engine.next_step = current_tick
	engine.all_birds_lift_leg()
	
	await rest_b(1)
	
	await rest_b(4)
	
	engine.c_jump(current_tick); await rest_b(2)
	await rest_b(6)
	engine.c_jump(current_tick); await rest_b(2)
	await rest_b(6)
	
	engine.c_jump(current_tick); await rest_b(2)
	await rest_b(2)
	engine.c_jump(current_tick); await rest_b(2)
	await rest_b(2)
	
	print("Long section")
	engine.c_jump(current_tick); await rest_b(2)
	await rest_b(14)
	engine.c_jump(current_tick); await rest_b(2)
	await rest_b(14)
	
	
	print("Chart end")

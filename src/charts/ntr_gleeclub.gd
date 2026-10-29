extends Chart


func _init(r_root) -> void:
	
	super(r_root)
	
	first_engine = "res://src/scenes/engines/ntr_gleeclub/gleeclub.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as NtrGleeClub
	root.metronome.swing = 32
	
	await rest_b(26)
	
	# Basic open and close
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	await rest_b(15)
	
	# Basic open and close
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	await rest_b(3)
	# Cue is right when the player closes their yap
	print('UNEXPECTED TOGETHER NOW!')
	engine.c_togethernow(current_tick, [4, 8, 11])
	
	await rest_b(12)
	
	# Basic open and close
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	await rest_b(15)
	
	# Basic open and close
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(1)
	engine.c_close(current_tick, 96)
	
	# Long part. Open for four beats then close
	await rest_b(7)
	print("Long open")
	engine.c_open(current_tick, 192, [7, 6, 3])
	await rest_b(4)
	engine.c_close(current_tick, 192)
	await rest_b(8)
	
	# Cue is about one beat after the player closes their yap
	engine.c_togethernow(current_tick, [4, 8, 11])
	
	await rest_b(8)
	print("Skill star moment")
	
	await rest(32)
	engine.c_open(current_tick, 192, [10, 10, 10])
	await rest(16)
	engine.c_close(current_tick, 192)
	await rest_b(1)
	
	engine.c_open(current_tick, 192, [10, 10, 10])
	await rest_b(1)
	engine.c_close(current_tick, 192)
	
	await rest_b(17)
	print("Chorus part")
	
	# Basic open
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(6)
	engine.c_allclose(current_tick, true)
	
	await rest_b(10)
	
	# The rhythm goes like this:
	# Beat (suwng)
	# 1						Choir kid 0 opens
	#
	#
	#
	# 3						Choir kid 1 opens
	#
	#
	#
	# 5						Player opens
	# 5.5					"To-"
	# 6						"ge-", Baton up
	# 6.5					"-ther "
	# 7						" now!" Baton down
	# 7.5					Choir kids wail
	#
	# 8.5					Choir kids close
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(4)
	engine.c_togethernow(current_tick, [4, 8, 11])
	await rest_b(1)
	engine.c_allclose(current_tick, true)
	
	await rest_b(11)
	
	# Basic open
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(6)
	engine.c_allclose(current_tick, true)
	
	await rest_b(10)
	
	# Basic open
	print("Semifinal open")
	engine.c_open(current_tick, 96, [3, 7, 10])
	await rest_b(6)
	engine.c_allclose(current_tick, true)
	
	await rest_b(6)
	
	await rest(32)
	engine.c_open(current_tick, 48, [7, 7, 7])
	await rest(16)
	engine.c_close(current_tick, 48)
	

extends Chart

func _init(r_root) -> void:
	
	super(r_root)
	
	first_engine = "res://src/scenes/engines/rvl_taptroupe/tap_troupe.tscn"


func run(engine: GameEngine = null) -> void:
	
	engine = engine as RvlTapTroupe
	
	engine.next_step = 96

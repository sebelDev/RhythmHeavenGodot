extends Chart

func _init(r_root) -> void:
	super(r_root)
	first_engine = "res://src/scenes/engines/ctr_catchytune/catchytune.tscn"


func run(engine: GameEngine = null) -> void:
	
	await rest_b(3)

class_name GameEngine extends CanvasLayer

@export var screen_size: Vector2 = Vector2(1920, 1080)

@export var can_handle_inputs := true

var root: GameRoot

func engine_handle_inputs() -> void:
	
	pass


func engine_process() -> void:
	
	pass


func _process(delta: float) -> void:
	
	if can_handle_inputs:
		engine_handle_inputs()
	
	engine_process()

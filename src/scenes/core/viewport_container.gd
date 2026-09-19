extends SubViewportContainer

@onready var viewport: SubViewport = $Viewport


func convert_aspect_ratio(old_size: Vector2, new_height: int) -> Vector2:
	
	var w0 = old_size.x
	var h0 = old_size.y
	
	var h1 = new_height
	var scale = h1 / h0
	var w1 = w0 * scale
	
	return Vector2(w1, h1)


func resize_to_engine(engine: GameEngine) -> void:
	
	viewport.size_2d_override = engine.screen_size
	size = convert_aspect_ratio(engine.screen_size, 1080)

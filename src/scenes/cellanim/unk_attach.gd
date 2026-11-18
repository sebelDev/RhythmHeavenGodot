@tool
extends Marker2D

@export var renderer: BXCADRenderer

## Uses global coordinates.
@export var offset_position: Vector2

@export var index_override: int = -1

@export var update_in_editor: bool = false

@export_tool_button("Reset", "Loop") var reset_button = update
@export_tool_button("Set Offset", "Vector2") var offset_button = set_offset

func update() -> void:
	
	if renderer == null:
		return
	
	var part = renderer.get_chosen_part()
	
	if part == null:
		return
	
	global_position = renderer.to_global(Vector2(part.pos)) + offset_position
	rotation_degrees = part.rotation
	scale = part.scale


func set_offset() -> void:
	
	if renderer == null:
		return
	
	var part = renderer.get_chosen_part(index_override)
	
	if part == null:
		print("Couldn't set offset")
		return
	
	offset_position = global_position - renderer.to_global(Vector2(part.pos))


func _ready() -> void:
	
	if renderer == null:
		return
	
	update()


func _process(_delta: float) -> void:
	
	if renderer == null:
		return
	
	if Engine.is_editor_hint() and not update_in_editor:
		return
	
	update()

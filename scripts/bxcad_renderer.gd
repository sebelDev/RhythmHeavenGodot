## A node that renders a certain sprite from a BXCAD file
@tool
class_name BXCADRenderer extends Node2D

@export var bxcad: BXCAD
@export var sprite_index: int

@export_tool_button("Render", "CanvasItem") var r = render
@export_tool_button("Clear children", "Remove") var c = clear

func clear() -> void:
	
	for child in get_children():
		child.queue_free()

func render() -> void:
	
	print("Rendering..!")
	
	clear()
	
	if bxcad is BRCAD:
		var sprite: Sprite = bxcad.sprites[sprite_index]
		
		print(sprite.parts.size(), " to the goal")
		
		var i = 0
		for part: SpritePart in sprite.parts:
			var spritepart = Sprite2D.new()
			spritepart.position = part.pos
			spritepart.texture = bxcad.texture
			spritepart.scale = part.scale
			spritepart.flip_h = part.flip_x
			spritepart.flip_v = part.flip_y
			spritepart.modulate.a = part.opacity
			spritepart.region_rect = part.texture_pos
			spritepart.region_enabled = true
			spritepart.rotation_degrees = part.rotation
			spritepart.name = "Part%s" % i
			
			add_child(spritepart)
			i += 1

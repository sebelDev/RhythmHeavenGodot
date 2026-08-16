## A node that renders a certain sprite from a BXCAD file
@tool
class_name BXCADRenderer extends Node2D

enum RenderMode {SPRITE, ANIMATION}

@export var bxcad: BXCAD
@export var index: int:
	set(val):
		
		index = max(val, 0)
		
		if bxcad != null:
			if render_mode == RenderMode.SPRITE:
				index = min(val, bxcad.sprites.size())
			else:
				index = min(val, bxcad.animations.size())
		
		if Engine.is_editor_hint():
			render()

## Only applicable if rendering animation. See [enum BXCADRenderer.RenderMode]
@export var frame: float:
	set(val):
		
		frame = max(val, 0)
		
		if Engine.is_editor_hint():
			render()


@export var render_mode := RenderMode.SPRITE

@export_tool_button("Render", "CanvasItem") var r = render
@export_tool_button("Clear children", "Remove") var c = clear

func clear() -> void:
	
	for child in get_children():
		if child.is_in_group("Sprite"):
			child.queue_free()


func render() -> void:
	
	clear()
	
	if bxcad is BRCAD or bxcad is BCCAD:
		
		if index >= bxcad.sprites.size() - 1 or index <= 0:
			return
		
		var sprite: CellSprite
		
		if render_mode == RenderMode.SPRITE:
			sprite = bxcad.sprites[index]
		else:
			var animation = bxcad.animations[index]
			
			# Find the first step that goes past the frame, and pick the previous one
			var step: CellAnimationStep
			var current_frame = 0
			var exceeded = false
			
			for s in animation.steps:
				
				if current_frame > frame:
					exceeded = true
					break
				
				current_frame += s.duration
				step = s
			
			if not exceeded:
				return
			
			sprite = bxcad.sprites[step.sprite]
		
		
		var i = 0
		for part: CellSpritePart in sprite.parts:
			var spritepart = Sprite2D.new()
			spritepart.add_to_group("Sprite")
			
			spritepart.texture = bxcad.texture
			
			# Duuuuude
			spritepart.centered = false
			
			spritepart.region_rect = part.texture_pos
			spritepart.region_enabled = true
			
			spritepart.position = part.pos
			spritepart.scale = part.scale
			spritepart.rotation_degrees = part.rotation
			
			# move bck
			var halfsize = Vector2(part.texture_pos.size / 2)
			spritepart.position -= halfsize.rotated(deg_to_rad(part.rotation)) - halfsize
			
			spritepart.flip_h = part.flip_x
			spritepart.flip_v = part.flip_y
			
			spritepart.modulate = part.multiply_color
			spritepart.modulate.a = part.opacity
			
			spritepart.name = "Part%s" % i
			
			add_child(spritepart)
			i += 1


func _ready() -> void:
	render()


func _process(delta: float) -> void:
	
	if not Engine.is_editor_hint():
		render()

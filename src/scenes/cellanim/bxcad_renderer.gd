## A node that renders a certain sprite from a BXCAD file
@tool
class_name BXCADRenderer extends Node2D

enum RenderMode {SPRITE, ANIMATION}

signal animation_complete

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

@export var texture_override: Texture2D

@export_tool_button("Render", "CanvasItem") var r = render
@export_tool_button("Clear children", "Remove") var c = clear

var current_animation_tween: Tween = null
var playing_animation := false

func clear() -> void:
	
	for child in get_children():
		if child.is_in_group("Sprite"):
			child.queue_free()


## Plays an animation in this object's [class BXCAD] using a [class Tween]
func play_animation(i: int, duration: float) -> void:
	
	# Setup the necessary properties
	playing_animation = true
	render_mode = RenderMode.ANIMATION
	index = i
	frame = 0
	
	# Check if the animation exists
	var animation: CellAnimation = bxcad.animations.get(index)
	if animation == null:
		printerr("%s couldn't find animation %s" % [name, index])
		return
	
	# Cancel the last tween
	if current_animation_tween != null:
		current_animation_tween.stop()
		current_animation_tween = null
	
	# Setup the tween
	var animation_length = animation.get_length() - 2
	#print(animation_length)
	current_animation_tween = create_tween()
	current_animation_tween.tween_property(self, "frame", animation_length, duration)
	
	# Play the animation
	current_animation_tween.play()
	
	# Emit animation_complete when the tween is done
	current_animation_tween.finished.connect(animation_complete.emit)
	
	# Set playing_animation to false when the signal is emitted
	current_animation_tween.finished.connect(set.bind("playing_animation", false))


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
			var step: CellAnimationStep = animation.steps[0]
			var current_frame = 0
			var exceeded = false
			
			for s in animation.steps:
				
				if current_frame >= frame:
					exceeded = true
					#print(current_frame, ", ", frame)
					break
				
				current_frame += s.duration
				step = s
			
			# Just use the last frame if not in editor
			if not exceeded:
				if Engine.is_editor_hint():
					return
				playing_animation = false
				step = animation.steps[-1]
			
			sprite = bxcad.sprites[step.sprite]
			#print(step.sprite, sprite)
		
		
		var i = 0
		for part: CellSpritePart in sprite.parts:
			var spritepart = Sprite2D.new()
			spritepart.add_to_group("Sprite")
			
			if texture_override != null:
				spritepart.texture = texture_override
			else:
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
			spritepart.modulate.a = part.opacity / 255.0
			
			spritepart.name = "Part%s" % i
			
			add_child(spritepart)
			i += 1


func _ready() -> void:
	render()


func _process(delta: float) -> void:
	
	if not Engine.is_editor_hint():
		render()

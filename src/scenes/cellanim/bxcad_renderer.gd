## A node that renders a certain sprite from a BXCAD file.[br]
## Uses custom drawing functions.
@tool
class_name BXCADRenderer extends Node2D

## NOTE:
## For animation drawing, the additional transform properties from animation steps are (mostly) not accounted for.
## This means some animations don't render the exact way they do ingame.

enum RenderMode {SPRITE, ANIMATION}

signal animation_complete

const FONT = preload("uid://cjw864v5u1b4h")

@export var bxcad: BXCAD
@export var index: int:
	set(val):
		
		index = max(val, 0)
		
		if bxcad != null:
			if render_mode == RenderMode.SPRITE:
				index = clamp(val, 0, bxcad.sprites.size() - 1)
			else:
				index = clamp(val, 0, bxcad.animations.size() - 1)
				if Engine.is_editor_hint():
					frame = 0.0
		
		queue_redraw()

## Only applicable if rendering animation. See [enum BXCADRenderer.RenderMode]
@export var frame: float:
	set(val):
		
		frame = max(val, 0)
		
		var animation: CellAnimation = bxcad.animations.get(index)
		if animation != null:
			frame = min(frame, animation.get_length())
		
		queue_redraw()


@export var render_mode := RenderMode.SPRITE
@export var texture_override: Texture2D

@export var show_special_position: bool = false

## Debugging tool.
@export var show_outline: bool = false

@export_tool_button("Redraw", "CanvasItem") var r = queue_redraw
#@export_tool_button("Clear children", "Remove") var c = clear

var current_animation_tween: Tween = null
var playing_animation := false

func clear() -> void:
	
	for child in get_children():
		if child.is_in_group("Sprite"):
			child.queue_free()


func cancel_animation() -> void:
	
	# Cancel the last tween
	if current_animation_tween != null:
		current_animation_tween.stop()
		current_animation_tween = null
		
		playing_animation = false


## Plays an animation in this object's [class BXCAD] using a [class Tween]
func play_animation(i: int, duration: float) -> void:
	
	cancel_animation()
	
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
	
	# Setup the tween
	var animation_length = animation.get_length() - 1
	#print(animation_length)
	current_animation_tween = create_tween()
	current_animation_tween.tween_property(self, "frame", animation_length, duration)
	
	# Play the animation
	current_animation_tween.play()
	
	# Emit animation_complete when the tween is done
	current_animation_tween.finished.connect(animation_complete.emit)
	
	# Set playing_animation to false when the signal is emitted
	current_animation_tween.finished.connect(set.bind("playing_animation", false))


## Returns the texture that will be used in rendering
func get_texture() -> Texture2D:
	
	if texture_override != null:
		return texture_override
	
	return bxcad.texture


func get_current_animation_step() -> CellAnimationStep:
	
	if render_mode == RenderMode.SPRITE:
		return
	
	# Find the first step that goes past the frame, and pick the previous one
	var animation = bxcad.animations.get(index) as CellAnimation
	var step: CellAnimationStep = animation.get_step_at_frame(frame)
	
	return step


## Returns the sprite that is supposed to be rendered
func get_current_sprite() -> CellSprite:
	
	if bxcad == null:
		return
	
	if index > bxcad.sprites.size() - 1 or index < 0:
		return
	
	var sprite: CellSprite
	
	if render_mode == RenderMode.SPRITE:
		sprite = bxcad.sprites[index]
	else:
		var step: CellAnimationStep = get_current_animation_step()
		
		if step == null:
			return
		
		sprite = bxcad.sprites.get(step.sprite)
	
	return sprite


## If [param i] == -1, custom will be used
func get_chosen_part(i: int = -1) -> CellSpritePart:
	
	var sprite = get_current_sprite()
	
	if sprite == null:
		return
	
	if i < 0:
		i = sprite.unk
	
	var part = sprite.parts.get(i)
	
	return part


func _draw() -> void:
	
	var sprite = get_current_sprite()
	
	if sprite == null:
		return
	
	var sprite_modulate = Color.WHITE
	var sprite_scale = Vector2(1.0, 1.0)
	var sprite_position = Vector2.ZERO
	var sprite_rotation: float = 0.0
	
	var step = get_current_animation_step()
	if step != null:
		sprite_modulate.a *= float(step.opacity) / 255.0
		sprite_scale = step.scale
		sprite_position = step.pos
		sprite_rotation = step.rotation
	
	var i = 0
	for part: CellSpritePart in sprite.parts:
		
		var part_modulate = sprite_modulate
		part_modulate.a *= float(part.opacity) / 255.0
		
		var region_size := Vector2(part.texture_pos.size)
		
		var draw_rotation := deg_to_rad(part.rotation)
		
		var draw_position = Vector2(part.pos)
		draw_position -= (region_size.rotated(draw_rotation) - region_size) / 2.0# * sprite_scale
		draw_position = draw_position.rotated(deg_to_rad(sprite_rotation))
		draw_position *= sprite_scale
		draw_position = draw_position
		draw_position += sprite_position
		
		var draw_scale = part.scale
		draw_scale *= sprite_scale
		if part.flip_x:
			draw_scale.x *= -1
			draw_position += Vector2(region_size.x, 0.0).rotated(draw_rotation).rotated(deg_to_rad(sprite_rotation)) * sprite_scale
		if part.flip_y:
			draw_scale.y *= -1
			draw_position += Vector2(0.0, region_size.y).rotated(draw_rotation).rotated(deg_to_rad(sprite_rotation)) * sprite_scale
		
		# 180 degrees
		if sprite_scale.x < 0:
			draw_rotation += PI
		if sprite_scale.y < 0:
			draw_rotation += PI
		
		draw_set_transform(
			draw_position, 
			draw_rotation + deg_to_rad(sprite_rotation),
			draw_scale
		)
		
		draw_texture_rect_region(
			get_texture(),
			Rect2(Vector2.ZERO, region_size),
			Rect2(part.texture_pos),
			part_modulate,
		)
		
		if show_outline:
			draw_set_transform(
				draw_position, 
				draw_rotation + deg_to_rad(sprite_rotation),
				Vector2(1.0, 1.0)
			)
			draw_rect(
				Rect2(Vector2(-2, -2), Vector2(4, 4)),
				Color(1.0, 0.0, 0.0),
			)
			draw_rect(
				Rect2(Vector2.ZERO, region_size * draw_scale),
				Color(1.0, 0.0, 0.0),
				false,
				1.0
			)
			draw_set_transform(
				draw_position, 
				0.0,
				Vector2(1.0, 1.0)
			)
			draw_string_outline(FONT, Vector2(-8, 0), str(i), HORIZONTAL_ALIGNMENT_CENTER, -10, 16, 1, Color.BLACK)
			draw_string(FONT, Vector2(-8, 0), str(i), HORIZONTAL_ALIGNMENT_CENTER)
		
		i += 1


func _ready() -> void:
	queue_redraw()

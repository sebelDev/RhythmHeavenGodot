## A small image taken directly from the texture sheet, which grouped with others creates a full frame of the animation, that is, a [Sprite]
## This is supposed to be BRCAD/BCCAD neutral because I'm not making two separate types for this.
class_name CellSpritePart extends Resource
	
## Rectangle that defines the bounds of the SpritePart in the texture itself
@export var texture_pos: Rect2i

@export_storage var unk: int

## Position where the part should be placed relative to the sprite
@export var pos: Vector2i

## Scaling factor for the X axis
@export var scale: Vector2

## Part rotation in degrees
@export var rotation: float

## Whether to flip the part on the X axis
@export var flip_x: bool

## Whether to flip the part on the Y axis
@export var flip_y: bool

## Opacity for the part
@export var opacity: int

## A color to apply the multiply blending mode with for the part in order to darken or tint it
@export var multiply_color: Color = Color(1, 1, 1)

## A color to apply the screen blending mode with for the part in order to lighten it
@export var screen_color: Color = Color(0, 0, 0)

@export var unk1: Variant

## Seems to identify certain parts for the code to apply effects or other
## textures too, or use them as interactive pieces (see: Feed Goat game)
@export var designation_id: int
@export var unk2: int

## Stereoscopic depth for the part. Not that we use this though =)
@export var depth: StereoDepth

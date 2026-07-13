## A small image taken directly from the texture sheet, which grouped with others creates a full frame of the animation, that is, a [code]Sprite[/code]
class_name SpritePart extends Resource
	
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

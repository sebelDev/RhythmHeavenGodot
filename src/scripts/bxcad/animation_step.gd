## These constitute an [CellAnimation], and are a reference to a [CellSprite]
## plus more information about it relative to the whole animation
class_name CellAnimationStep extends Resource

## A reference to the index number of the [CellSprite] this CellAnimationStep uses
@export var sprite: int

## Duration of the frame (in unknown units, seems to have changeable speed)
@export var duration: int

@export var unk0: int

## Scaling factor
@export var scale: Vector2

## Rotation in degrees
@export var rotation: float

## Opacity for the sprite
@export var opacity: int

@export var unk1: PackedInt32Array

## BCCAD exclusive.
@export var pos: Vector2
@export var depth: float
@export var multiply_color: Color
@export var unk: Variant

'''
#[derive(Serialize, Deserialize, Clone)]
pub struct AnimationStep {
    /// 
    pub sprite: u16,
    /// Duration of the frame (in unknown units, seems to have changeable speed)
    pub duration: u16,
    pub unk0: u32,
    /// Scaling factor for the X axis
    pub scale_x: f32,
    /// Scaling factor for the Y axis
    pub scale_y: f32,
    /// Rotation in degrees
    pub rotation: f32,
    /// Opacity for the sprite
    pub opacity: u8,
    pub unk1: [u8; 3],
}
'''
